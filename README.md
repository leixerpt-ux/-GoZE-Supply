# GoZE Supply — Operations Workspace

A responsive, local-first business operations application for small distributors. Built from scratch as a polished static web app with an optional Supabase setup path.

## Included modules
- Command Center dashboard with revenue/profit charts and operational signals
- Customers, products/inventory, suppliers
- Smart quote builder and sale/order workflow
- Inventory decrement on saved sale; customer history updates
- Delivery price/cost estimator with editable assumptions
- Analytics, task calendar, CSV exports, JSON backup/restore
- Setup Assistant, Connections and workspace settings
- PWA manifest and installable app shell
- Supabase PostgreSQL schema with per-user row-level security policies

## Run locally
Open `index.html` in a modern browser, or serve this folder from a static host. For GitHub Pages, upload the **contents** of this folder to the repository root and enable Pages.

## Important current limitations
This release is a functional **local-first front end**, not yet a production multi-user SaaS. Records are stored in browser `localStorage` on the current device/browser. The Supabase SQL file creates the database foundation, but the application does not yet have a Supabase client/authentication/data-sync layer. The Setup Assistant deliberately reports that a live connection is not verified. Do not use this build as the sole storage location for critical business records; download backups.

- No secure login or cross-device cloud sync yet.
- No live route/distance API; delivery estimator uses user-entered distance/time.
- No direct reading/automation of personal WhatsApp chats or Facebook Marketplace.
- No automatic tax determination; configure tax only after confirming applicable rules.
- Orders support one primary product line per saved sale in this first release. Quotes and orders can be edited through the workflow, but full multi-line invoice PDF generation is a later phase.
- Cancelled orders remain in history and are excluded from sales totals. Stock is not automatically restored on cancellation.

## Supabase setup
1. Create a Supabase project.
2. Open SQL Editor and run `sql/goze_schema.sql`.
3. The schema enables RLS and scopes business rows to `auth.uid()`.
4. A subsequent development phase must implement Supabase Auth, client initialization, data access, migration from local storage, and end-to-end tests before cloud data can be enabled.

Never expose a service-role key, secret key or database password in a browser application. Use a publishable/anon key only with correct RLS policies.

## Design
Deep teal/navy, restrained aqua accents, Manrope + DM Sans typography, responsive sidebar, custom brand mark, interactive canvas charts, compact operational tables and mobile layouts.
