# G0 toolchain manifest

- **Measured:** 2026-12-13 (Asia/Yangon) at SHA-A `1c37486`
- **D-1 update:** 2026-12-13 — actions pinned to commit SHAs, gitleaks SHA-256
  verified, govulncheck pinned, redacted report exported, and the GHAS-only
  dependency review replaced with checksum-verified OSV-Scanner v2.7.1 (§1, §2,
  §5).
- **Purpose:** record the toolchain that produced the SHA-A CI result and the
  supply-chain pins added by D-1, plus the reproducibility gaps that remain open.

## 1. Components

| Component | Version | Source of truth | Pinning status |
|---|---|---|---|
| Go | 1.27.5 | `backend/go.mod`, `go.work`, `.github/workflows/ci.yml` (`go-version: "1.27.5"`) | pinned |
| staticcheck | 2026.2.2 | `ci.yml` (`go run honnef.co/go/tools/cmd/staticcheck@2026.2.2`) | version pinned; module fetched at run time |
| govulncheck | v1.11.0 (requires Go 1.26.0) | `ci.yml` (`go run golang.org/x/vuln/cmd/govulncheck@v1.11.0`) | version pinned (D-1); module integrity via the Go checksum database |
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
| gitleaks | v8.30.1 | `ci.yml` (release tarball, SHA-256 verified) | version and checksum pinned (D-1) |
| OSV-Scanner | v2.7.1 | `ci.yml` (release binary, SHA-256 verified) | version and checksum pinned (D-1) |

`gitleaks_8.30.1_linux_x64.tar.gz` SHA-256:
`551f6fc83ea457d62a0d98237cbad105af8d557003051f41f3e7ca7b3f2470eb`.
Source: official release asset `gitleaks_8.30.1_checksums.txt` at
https://github.com/gitleaks/gitleaks/releases/tag/v8.30.1. CI downloads that
checksum asset and runs `sha256sum -c`; the same hash was re-verified locally on
2026-12-13.

`osv-scanner_linux_amd64` SHA-256:
`fb7dab19a8bd9bbe5c3189f09d4b7ee1820c9553a23bac202648a56efd2f6ee8`.
Source: official release asset `osv-scanner_SHA256SUMS` at
https://github.com/google/osv-scanner/releases/tag/v2.7.1. CI verifies the
download with `sha256sum -c`; the same hash was re-verified locally on
2026-12-13. The dependency gate is OSV-Scanner default relevance mode: any
vulnerability it reports fails the `dependency-scan` job. The JSON report is
retained as a 30-day artifact.

## 2. Actions referenced (D-1)

Every `uses:` is pinned to a 40-character commit SHA. The `supply-chain` CI job
fails any workflow reference that is not.

| Action | Pinned commit | Tag |
|---|---|---|
| `actions/checkout` | `11d5960a326750d5838078e36cf38b85af677262` | `v4` |
| `actions/setup-go` | `40f1582b2485089dde7abd97c1529aa768e1baff` | `v5` |
| `subosito/flutter-action` | `1a449444c387b1966244ae4d4f8c696479add0b2` | `v2` |
| `actions/upload-artifact` | `ea165f8d65b6e75b540449e92b4886f43607fa02` | `v4` |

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
go run golang.org/x/vuln/cmd/govulncheck@v1.11.0 ./...
go test -race ./...
go build ./...

# security (from repository root)
# checksum asset: gitleaks_8.30.1_checksums.txt (official v8.30.1 release)
sha256sum -c <(grep ' gitleaks_8.30.1_linux_x64.tar.gz$' checksums.txt \
  | sed 's#gitleaks_8.30.1_linux_x64.tar.gz#gitleaks.tar.gz#')
/tmp/gitleaks git . --redact --log-opts="--all" \
  --report-format json --report-path gitleaks-report.json

# dependency scan (from repository root)
# checksum asset: osv-scanner_SHA256SUMS (official v2.7.1 release)
/tmp/osv-scanner scan source -r . --format json --output-file osv-report.json

# mobile (from apps/mobile/)
flutter pub get
flutter gen-l10n
flutter analyze --fatal-infos
dart format --output=none --set-exit-if-changed lib test
flutter test
flutter build apk --debug --flavor dev -t lib/main_dev.dart
```

## 5. Open reproducibility gaps

- `govulncheck@latest` — **closed by D-1**: pinned to v1.11.0 (requires Go
  1.26.0; CI uses Go 1.27.5).
- Actions tag references — **closed by D-1**: pinned to commit SHAs and enforced
  by the `supply-chain` job.
- gitleaks without checksum / no retained report — **closed by D-1**: SHA-256
  verified and the redacted report uploaded as a 30-day CI artifact (F-04). Trust
  is anchored to the official GitHub release checksum asset; upstream release
  compromise is outside this control.
- GHAS dependency review — **replaced in D-1**: unavailable on this private
  repository without GitHub Advanced Security. `dependency-scan` now runs
  checksum-verified OSV-Scanner v2.7.1 with the gate "any reported vulnerability
  fails CI"; `govulncheck` continues to run for Go. OSV-Scanner found no
  vulnerabilities in `backend/go.mod` or `apps/mobile/pubspec.lock` on
  2026-12-13.
- OSV coverage is limited to recognized manifests/lockfiles in this repository
  (`backend/go.mod`, `apps/mobile/pubspec.lock`). Gradle/Maven transitive
  dependencies are not lockfiled here, so they are not scanned; adding Gradle
  dependency locking would be a separate decision.
- Service images (`postgis/postgis:16-3.4`, `redis:7`) remain tag-referenced;
  R-02 is only partially closed.
- The GitHub-managed `ubuntu-24.04` image changes over time; per-run toolchain
  captures are required if bit-exact rebuilds are ever claimed.
- A5 stays partial until the service images are digest-pinned.
