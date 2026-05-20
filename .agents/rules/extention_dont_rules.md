---
trigger: always_on
---

- NEVER override operators in extensions unless it's mathematically obvious.
- NEVER add extensions on dynamic or Object — too broad, causes confusion.
- NEVER duplicate what the SDK already provides natively.
- NEVER add Flutter-specific code (widgets, context) to domain-layer extensions.
  Domain extensions must be pure Dart only.
- NEVER chain more than 3 extension calls on a single expression — extract 
  to a variable for readability.
- Extensions on third-party types (GoRouter, Bloc) are allowed ONLY in 
  core/extensions/ and must be clearly documented.