# nexus_mobile

NEXUS Android client (Flutter). Phase 1 foundation: dev/stg/prod flavors, API/GraphQL/WS client
skeletons, secure token storage with single-flight refresh, router, token-based theme, and
Myanmar-first localization.

Run (from `apps/mobile`):

```bash
flutter pub get
flutter gen-l10n
flutter run --flavor dev -t lib/main_dev.dart --dart-define=API_BASE=http://10.0.2.2:8080
```

Build: `flutter build apk --debug --flavor dev -t lib/main_dev.dart`.
Prod requires `--dart-define=API_BASE=https://...`; there is no baked-in production URL.
