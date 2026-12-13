# G0 toolchain manifest

- **Measured:** 2026-12-13 (Asia/Yangon) at SHA-A `1c37486`
- **Purpose:** record the toolchain that produced the SHA-A CI result, and the
  reproducibility gaps that remain open. This manifest records state; it does not fix
  the gaps (R-02).

## 1. Components

| Component | Version | Source of truth | Pinning status |
|---|---|---|---|
| Go | 1.27.5 | `backend/go.mod`, `go.work`, `.github/workflows/ci.yml` (`go-version: "1.27.5"`) | pinned |
| staticcheck | 2026.2.2 | `ci.yml` (`go run honnef.co/go/tools/cmd/staticcheck@2026.2.2`) | version pinned; module fetched at run time |
| govulncheck | `@latest` | `ci.yml` (`go run golang.org/x/vuln/cmd/govulncheck@latest`) | **unpinned** (R-02) |
| Flutter | 3.50.1 (`stable`) | `ci.yml` (`subosito/flutter-action@v2`) | pinned |
| Dart | bundled with Flutter 3.50.1 | Flutter SDK | pinned via Flutter |
| Java | 17 | `apps/mobile/android/app/build.gradle.kts` (`sourceCompatibility`/`jvmTarget`) | pinned |
| Gradle | 9.5.0 | `apps/mobile/android/gradle/wrapper/gradle-wrapper.properties` | pinned by wrapper |
| Android Gradle Plugin | 9.3.1 | `apps/mobile/android/settings.gradle.kts` | pinned |
| Kotlin | 2.4.20 | `apps/mobile/android/settings.gradle.kts` | pinned |
| Android SDK | `compileSdk`/`targetSdk` 35, `minSdk` 24 | `build.gradle.kts` (Flutter-provided values) | defined by Flutter 3.50.1 |
| CI runner | `ubuntu-24.04` | `ci.yml` | moving image (GitHub-managed) |
| PostgreSQL service | `postgis/postgis:16-3.4` | `ci.yml` | tag, not digest (R-02) |
| Redis service | `redis:7` | `ci.yml` | tag, not digest (R-02) |
| gitleaks | v8.30.1 | `ci.yml` (release tarball download) | version pinned; **no checksum** (F-04) |

## 2. Actions referenced (R-02)

| Action | Reference | Pinning status |
|---|---|---|
| `actions/checkout` | `@v4` | tag |
| `actions/setup-go` | `@v5` | tag |
| `subosito/flutter-action` | `@v2` | tag |
| `actions/dependency-review-action` | `@v4` (PR only) | tag |

## 3. Lockfiles and manifests (SHA-256)

Measured with `sha256sum` on 2026-12-13:

| File | SHA-256 |
|---|---|
| `backend/go.mod` | `7d0ef3371aff11252783675e098b86f5bedae4e29e81ffb90898df714a1d55f3` |
| `backend/go.sum` | `7556bbf2ecaac2602ce4562797618550daa343aaad9a0fa4fd2de95181183cd1` |
| `go.work` | `ac371e74549257d7777d7faafb55c5c6024814e0dd892df4ded48b40d891bf6b` |
| `apps/mobile/pubspec.yaml` | `8d381eca0e7b3551474b49b3a0be25d26d222d0dbb099c575e2885d4ff3f3101` |
| `apps/mobile/pubspec.lock` | `396636b2d96d6a360e372842ac7fba753b5b0c87ac23aa167d283e8517b903d3` |

The Gradle wrapper JAR and distribution are pinned by the wrapper properties; the JAR
hash is not recorded here.

## 4. Reproduction commands (CI equivalents)

```
# backend (from backend/)
gofmt -l .                      # expected empty
go vet ./...
go run honnef.co/go/tools/cmd/staticcheck@2026.2.2 ./...
go run golang.org/x/vuln/cmd/govulncheck@latest ./...
go test -race ./...
go build ./...

# mobile (from apps/mobile/)
flutter pub get
flutter gen-l10n
flutter analyze --fatal-infos
dart format --output=none --set-exit-if-changed lib test
flutter test
flutter build apk --debug --flavor dev -t lib/main_dev.dart
```

## 5. Open reproducibility gaps

- `govulncheck@latest` is a moving target; a green result today is not reproducible
  later (R-02).
- Actions and service images are tag-referenced; tags can move (R-02).
- The gitleaks binary is downloaded without checksum verification (F-04/R-02).
- The GitHub-managed `ubuntu-24.04` image changes over time; per-run toolchain captures
  are required if bit-exact rebuilds are ever claimed.
- These gaps do not close A5; A5 stays partial until R-02 lands.
