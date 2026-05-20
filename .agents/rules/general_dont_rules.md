---
trigger: always_on
---

- No print() anywhere. Use a Logger abstraction.
- No hardcoded colors, sizes, or strings in widget files. Use AppTheme / AppStrings / AppSizes.
- No circular dependencies between features.
- No direct package imports in domain layer (pure Dart only).
- No BuildContext stored in a variable outside of widget build().
- No async void functions (except event handlers). Always return Future<T>.
- No lateinit-style code (avoid using ! force-unwrap on nullable unless 100% guaranteed).