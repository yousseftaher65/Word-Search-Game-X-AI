---
trigger: always_on
---

- Use Either<Failure, T> (dartz package) for all use case return types.
- Never throw exceptions from repositories — catch and return Failure.
- Define typed Failure classes: NetworkFailure, ParseFailure, AIFailure.
- The UI layer only receives clean state (error state with a message), never raw exceptions.
- Every async function must have a try/catch at the data source level.