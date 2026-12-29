# GoZE Supply V10 — Visual Rebuild

This package refreshes the complete interface layer of the existing GoZE Supply local-first app while retaining the existing `goze_supply_v1` data key and business data model.

## Changes
- New custom GoZE icon family (SVG, 192px, 512px and Apple touch icon).
- New visual system: deep petrol/navy, bright aqua, restrained orange accent, stronger typography, tighter hierarchy and compact mobile layout.
- Rebuilt responsive styling for dashboard, navigation, cards, tables, forms, modals, charts, splash and mobile drawer.
- Updated PWA manifest, portrait orientation, icon references and service-worker cache to V10.
- Corrected the icon path to the actual `assets/` directory included in this archive.
- Retains existing customers, products, suppliers, quotes, orders, delivery, analytics, calendar, settings and local backup/restore logic from V9.

## Important
- Data remains in this browser/device under `goze_supply_v1`; back it up before replacing files.
- Cloud sync, production login, live maps and WhatsApp API are not included.
- This package has not been interaction-tested in iOS Safari in this environment. Do not treat all workflows as verified.

## Publish
Upload the CONTENTS of this folder to the repository root, replacing files with matching names. Keep `assets/` intact. Commit as `GoZE Supply V10`. After Pages updates, open the Safari URL first. If an installed Home Screen app still shows old content, remove that shortcut and add it again after Safari displays the new release.
