# Whisker Flutter POC

A Flutter proof of concept recreating three screens of the Whisker app
(Home, Devices, Pets), with all editorial content served from Contentstack
via the Delivery API.

## Content model

| Content type | Purpose |
|---|---|
| `device` | Devices tab list item — title, icon, sort order |
| `pet_profile` | Pets tab card — name, photo, breed, environment, sex, age, zodiac sign |
| `blog_post` | Blog card featured on Home — title, image, summary, CTA label, external URL |
| `home_page` (singleton — only one entry should ever exist) | CMS-editable section titles/CTA copy for Home, plus a reference to featured `blog_post` entries |

Schemas live as JSON under [`contentstack/content_types/`](contentstack/content_types/)
and are the source of truth — re-run the setup script to reproduce the
content model on a fresh stack.

App branding (the Whisker wordmark/logo mark) is bundled app chrome, not
CMS content, so it isn't modeled as a content type.

## Contentstack setup (one-time, idempotent)

[`contentstack/scripts/setup.mjs`](contentstack/scripts/setup.mjs) creates
the content types, uploads placeholder assets, creates entries, and
publishes everything to an environment. Safe to re-run — it skips content
types/entries that already exist.

```bash
CS_API_KEY=<stack api key> \
CS_MANAGEMENT_TOKEN=<management token> \
CS_ENVIRONMENT=development \
node contentstack/scripts/setup.mjs
```

The Management Token is only ever used here, from the shell environment —
it's never written to disk or bundled into the app.

## Running the Flutter app

1. Copy `.env.example` to `.env` and fill in your stack's **Delivery**
   Token (not the Management Token — the app only needs read access):

   ```
   CONTENTSTACK_API_KEY=...
   CONTENTSTACK_DELIVERY_TOKEN=...
   CONTENTSTACK_ENVIRONMENT=development
   CONTENTSTACK_BASE_URL=https://cdn.contentstack.io
   ```

   `.env` is gitignored — it's local-only.

2. Get packages and run:

   ```bash
   flutter pub get
   flutter run
   ```

## Architecture

- `lib/core/network/contentstack_client.dart` — thin `http`-based wrapper
  around the Delivery REST API. Deliberately not the official `contentstack`
  Dart SDK, since that package pulls in `sqflite` for offline caching, which
  has no Web implementation and needs extra native setup on desktop — both
  targets for this POC.
- `lib/repositories/content_repository.dart` — typed methods
  (`getHomePage`, `getDevices`, `getPets`) that the screens depend on,
  provided app-wide via `provider`.
- `lib/models/` — plain Dart models mapping Delivery API JSON to typed
  objects.
- `lib/screens/` — one folder per tab (`home`, `devices`, `pets`, `shop`);
  `shop` is a placeholder since it wasn't part of the three screens being
  recreated.
- `lib/widgets/async_value_builder.dart` — shared loading/error/retry
  handling for the three network-backed screens.
