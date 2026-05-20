---
trigger: always_on
---

- NEVER add a package without checking pub.dev for the latest 
  version compatible with Dart SDK ^3.11.0.
- NEVER use dio interceptors outside of core/network/.
- NEVER use shared_preferences for sensitive data — 
  use flutter_secure_storage instead.
- NEVER import a package in the domain layer. 
  Domain is pure Dart — only dartz is allowed as an exception.
- If a package requires a newer Flutter version, it is REJECTED.
  Find an alternative compatible with 3.41.0.
- Run fvm flutter pub upgrade --major-versions only when all 
  packages are verified compatible first.
- Always run fvm flutter pub get after any pubspec.yaml change.
- Always run fvm dart run build_runner build --delete-conflicting-outputs
  after any code generation change.