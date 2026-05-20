---
trigger: always_on
---

Naming:
- Classes: PascalCase. Files: snake_case. Variables/methods: camelCase.
- Boolean variables start with is, has, can, should (e.g. isLoading, hasError).
- Never use abbreviations. gridCellWidget not gCW.
- Repository interfaces: IWordRepository. Implementations: WordRepositoryImpl.

Functions & Methods:
- Max 20 lines per function. If longer, extract.
- Max 3 parameters per function. If more, use a data class or named params.
- Functions do ONE thing. Name them with a verb: generatePuzzle(), validateWord().
- No nested ternary operators. Use early returns.
- No magic numbers or strings. Use constants classes or enums.

Const & Final:
- Everything that can be const, must be const.
- All class fields that don't change must be final.
- Create a dedicated AppConstants class for all magic values.