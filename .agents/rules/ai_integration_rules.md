---
trigger: always_on
---

- The AI call lives ONLY in a RemoteDataSource class (e.g. AIPuzzleDataSource).
- The domain layer knows nothing about Claude/API. It only calls IWordRepository.
- Map the raw AI JSON response to a domain Entity immediately inside the data layer.
- Define a strict PuzzleResponseModel with fromJson() for the AI payload.
- The AI prompt template is a constant in a dedicated AIPromptBuilder class.
- Retry logic and timeout handling live in the data source, not in the Bloc.