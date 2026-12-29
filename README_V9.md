# GoZE Supply V9 — Usability Fix Pack

This archive contains the complete set of files from the previously supplied V8 package, with targeted corrections to the workflows reported by the owner.

## What changed
- Customer form: name, phone, address only. Notes are optional/collapsed. No email field.
- Customer list/search: phone instead of email.
- Supplier form/list: name, phone, address; optional contact person and note are collapsed. No email field. Edit and remove actions are present.
- Product form: product name, unit cost, selling price and stock quantity first. SKU, supplier and reorder threshold are optional/collapsed.
- Selecting an existing customer during sale entry copies their name and saved address into the sale.
- New custom app monogram replaces the previous icon; manifest and service-worker cache updated to V9.
- Mobile modals and input controls refined.

## Publish
Extract the archive and upload its contents to the root of the existing `-GoZE-Supply` repository, replacing files with matching names. Do not upload the ZIP itself. Keep a backup of current browser data before changing the deployed app. GitHub Pages may take a few minutes to publish. On iPhone, close the installed PWA fully and reopen it after publication; if it still shows the old version, remove the Home Screen shortcut and add it again after verifying Safari shows V9.

## Honest status
JavaScript syntax was checked with Node. This environment cannot perform a real Safari/iPhone interaction test or deploy to GitHub. No claim is made that all app workflows are bug-free. Cloud sync, real authentication, live maps and WhatsApp integrations remain unimplemented.
