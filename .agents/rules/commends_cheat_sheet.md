---
trigger: always_on
---

# Get packages
fvm flutter pub get

# Run app
fvm flutter run

# Build
fvm flutter build apk --release
fvm flutter build ios --release

# Code generation
fvm dart run build_runner build --delete-conflicting-outputs

# Watch mode for code gen
fvm dart run build_runner watch --delete-conflicting-outputs

# Flutter gen (assets)
fvm dart run flutter_gen:generate

# Run tests
fvm flutter test

# Analyze
fvm flutter analyze