# GoZE Supply — Complete integrated build (v8)

This package combines the GoZE Supply V5 application with the visual redesign layer. Upload the CONTENTS of this ZIP to the ROOT of the GitHub repository `leixerpt-ux/-GoZE-Supply`, replacing same-named files. Keep the `sql/` and `docs/` folders.

## Included
- Existing application logic (`app.js`) and local data model (`goze_supply_v1`) retained from V5.
- Redesigned mobile-first shell, branded splash, updated styles, logo asset and language selector layer.
- Updated service-worker cache name and asset list to reduce stale Safari/PWA versions.

## Important limitations (not falsely represented as complete)
- Data is local to each browser/device; cloud sync is not active.
- The English/Spanish selector translates the shell/navigation only; not every form, notification, table or generated message.
- The splash screen is an intro/loading screen, NOT user authentication. Production login/security is not implemented.
- Live route calculation/maps, WhatsApp integration, push notifications, PDF invoices and multi-user access are not implemented.
- The app has not been end-to-end tested on a physical iPhone in this environment.

## Publish
1. Download this ZIP and extract it.
2. Upload all extracted CONTENTS to the repository root (not the ZIP itself and not the enclosing folder).
3. Replace same-named files when GitHub asks. Keep `sql/` and `docs/`.
4. GitHub Pages should use branch `main`, folder `/ (root)`.
5. Open the Pages URL in Safari. If an installed Home Screen copy remains stale, remove that shortcut, open the updated site in Safari, then Add to Home Screen again.

## Data safety
The app retains localStorage key `goze_supply_v1`; nevertheless, export a JSON backup from the app before replacing files. Never clear Safari website data unless you have a backup.
