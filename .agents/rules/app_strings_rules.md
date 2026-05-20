---
trigger: always_on
---

- One file, one abstract class, no functions, no instantiation.
- Every string is static const String.
- Keys follow the pattern: featureName + DescriptiveName 
  e.g. homeTopicHint, gameClueLabel, errorNetwork.
- For dynamic text (plurals, suffixes), define the parts as 
  separate constants and compose them in the widget or extension.
  
  Example — pluralization in widget:
    final label = count == 1
        ? AppStrings.gameWordSingular
        : AppStrings.gameWordPlural;

  Example — suffix composition in widget:
    '$score ${AppStrings.resultScoreSuffix}'

- NEVER put functions or getters in this file.
- NEVER duplicate a string — if used in 2+ features, prefix with app.
- NEVER hardcode any user-facing string outside this file.
- Adding a new string always goes at the bottom of its feature section.