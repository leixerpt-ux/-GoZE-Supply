-- GoZE Supply initial Supabase schema (PostgreSQL / Supabase)
-- Review before applying. All business rows are isolated by auth.uid().
create extension if not exists pgcrypto;

create table if not exists public.profiles (
  id uuid primary key references auth.users(id) on delete cascade,
  full_name text,
  business_name text not null default 'GoZE Supply',
  currency text not null default 'CAD' check (currency in ('CAD','USD','EUR','GBP')),
  created_at timestamptz not null default now(), updated_at timestamptz not null default now()
);
create table if not exists public.customers (
  id uuid primary key default gen_random_uuid(), user_id uuid not null references auth.users(id) on delete cascade,
  name text not null, phone text, email text, address text, notes text,
  created_at timestamptz not null default now(), updated_at timestamptz not null default now()
);
create table if not exists public.suppliers (
  id uuid primary key default gen_random_uuid(), user_id uuid not null references auth.users(id) on delete cascade,
  name text not null, contact text, email text, phone text, notes text,
  created_at timestamptz not null default now(), updated_at timestamptz not null default now()
);
create table if not exists public.products (
  id uuid primary key default gen_random_uuid(), user_id uuid not null references auth.users(id) on delete cascade,
  supplier_id uuid references public.suppliers(id) on delete set null,
  name text not null, sku text, unit_cost numeric(12,2) not null default 0 check(unit_cost>=0),
  selling_price numeric(12,2) not null default 0 check(selling_price>=0),
  stock integer not null default 0 check(stock>=0), reorder_point integer not null default 0 check(reorder_point>=0),
  created_at timestamptz not null default now(), updated_at timestamptz not null default now(),
  unique(user_id,sku)
);
create table if not exists public.quotes (
  id uuid primary key default gen_random_uuid(), user_id uuid not null references auth.users(id) on delete cascade,
  customer_id uuid references public.customers(id) on delete set null, quote_number text not null,
  customer_name text not null, subtotal numeric(12,2) not null default 0, tax numeric(12,2) not null default 0,
  delivery_charge numeric(12,2) not null default 0, delivery_cost numeric(12,2) not null default 0,
  total numeric(12,2) not null default 0, estimated_profit numeric(12,2) not null default 0,
  status text not null default 'Draft' check(status in ('Draft','Sent','Accepted','Converted','Expired','Cancelled')),
  created_at timestamptz not null default now(), unique(user_id,quote_number)
);
create table if not exists public.orders (
  id uuid primary key default gen_random_uuid(), user_id uuid not null references auth.users(id) on delete cascade,
  customer_id uuid references public.customers(id) on delete set null, order_number text not null,
  customer_name text not null, subtotal numeric(12,2) not null default 0, tax numeric(12,2) not null default 0,
  delivery_charge numeric(12,2) not null default 0, delivery_cost numeric(12,2) not null default 0,
  total numeric(12,2) not null default 0, gross_profit numeric(12,2) not null default 0,
  payment_status text not null default 'Unpaid' check(payment_status in ('Unpaid','Partial','Paid')),
  status text not null default 'Pending' check(status in ('Pending','Confirmed','Out for delivery','Completed','Cancelled')),
  delivery_address text, created_at timestamptz not null default now(), unique(user_id,order_number)
);
create table if not exists public.order_items (
  id uuid primary key default gen_random_uuid(), user_id uuid not null references auth.users(id) on delete cascade,
  order_id uuid not null references public.orders(id) on delete cascade,
  product_id uuid references public.products(id) on delete set null,
  product_name text not null, quantity integer not null check(quantity>0),
  unit_price numeric(12,2) not null check(unit_price>=0), unit_cost numeric(12,2) not null check(unit_cost>=0),
  line_total numeric(12,2) generated always as (quantity*unit_price) stored
);
create table if not exists public.expenses (
  id uuid primary key default gen_random_uuid(), user_id uuid not null references auth.users(id) on delete cascade,
  category text not null, description text, amount numeric(12,2) not null check(amount>=0), incurred_on date not null default current_date,
  created_at timestamptz not null default now()
);
create table if not exists public.business_tasks (
  id uuid primary key default gen_random_uuid(), user_id uuid not null references auth.users(id) on delete cascade,
  title text not null, notes text, due_date date, priority text not null default 'Normal' check(priority in ('Low','Normal','High')),
  status text not null default 'Open' check(status in ('Open','Done','Cancelled')), created_at timestamptz not null default now()
);
create table if not exists public.activity_log (
  id bigint generated always as identity primary key, user_id uuid not null references auth.users(id) on delete cascade,
  event_type text not null, description text, created_at timestamptz not null default now()
);

-- Profile bootstrap for new auth users.
create or replace function public.handle_new_user() returns trigger language plpgsql security definer set search_path=public as $$
begin
  insert into public.profiles(id, full_name) values(new.id, coalesce(new.raw_user_meta_data->>'full_name','')) on conflict(id) do nothing;
  return new;
end; $$;
drop trigger if exists on_auth_user_created on auth.users;
create trigger on_auth_user_created after insert on auth.users for each row execute procedure public.handle_new_user();

-- Updated-at helper.
create or replace function public.set_updated_at() returns trigger language plpgsql as $$
begin new.updated_at=now(); return new; end; $$;
drop trigger if exists profiles_updated_at on public.profiles;
create trigger profiles_updated_at before update on public.profiles for each row execute procedure public.set_updated_at();
drop trigger if exists customers_updated_at on public.customers;
create trigger customers_updated_at before update on public.customers for each row execute procedure public.set_updated_at();
drop trigger if exists suppliers_updated_at on public.suppliers;
create trigger suppliers_updated_at before update on public.suppliers for each row execute procedure public.set_updated_at();
drop trigger if exists products_updated_at on public.products;
create trigger products_updated_at before update on public.products for each row execute procedure public.set_updated_at();

-- Enable row-level security on every user-data table.
alter table public.profiles enable row level security;
alter table public.customers enable row level security;
alter table public.suppliers enable row level security;
alter table public.products enable row level security;
alter table public.quotes enable row level security;
alter table public.orders enable row level security;
alter table public.order_items enable row level security;
alter table public.expenses enable row level security;
alter table public.business_tasks enable row level security;
alter table public.activity_log enable row level security;

drop policy if exists "profile owner access" on public.profiles;
create policy "profile owner access" on public.profiles for all using (id=auth.uid()) with check (id=auth.uid());
-- Generate isolated CRUD policies for all tables carrying user_id.
do $$ declare t text; begin
 foreach t in array array['customers','suppliers','products','quotes','orders','order_items','expenses','business_tasks','activity_log'] loop
  execute format('drop policy if exists %I on public.%I', t||'_owner_access', t);
  execute format('create policy %I on public.%I for all using (user_id=auth.uid()) with check (user_id=auth.uid())', t||'_owner_access', t);
 end loop;
end $$;
create index if not exists customers_user_name_idx on public.customers(user_id, name);
create index if not exists products_user_name_idx on public.products(user_id, name);
create index if not exists orders_user_created_idx on public.orders(user_id, created_at desc);
create index if not exists tasks_user_due_idx on public.business_tasks(user_id, due_date);

-- NOTE: The front-end in this ZIP is currently local-first. Applying this schema
-- creates the secure database foundation, but does NOT itself connect/sync the app.
