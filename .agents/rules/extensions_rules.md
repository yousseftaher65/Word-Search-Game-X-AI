---
trigger: always_on
---

General Rules:
- Extensions live in core/extensions/ — one file per extended type.
- Extension files are named by type: context_extensions.dart, 
  string_extensions.dart, list_extensions.dart, etc.
- Extensions only contain pure, stateless, reusable utility logic.
- NEVER put business logic in an extension. No API calls, no Bloc access.
- Every extension method must be covered by a unit test.
- Extensions are named descriptively — the method name must read 
  naturally on the type.

  BAD:  'planet'.process()
  GOOD: 'planet'.capitalize() / 'planet'.isBlank / 'planet'.toTitleCase()