---
trigger: always_on
---

- Every use case must have a unit test.
- Every Bloc/Cubit must have a bloc_test unit test.
- Repository implementations must be tested with a mocked data source.
- Widget tests for all screen-level widgets.
- No business logic without a test. No exceptions.
- Use mocktail for mocking. Never use manual stubs.