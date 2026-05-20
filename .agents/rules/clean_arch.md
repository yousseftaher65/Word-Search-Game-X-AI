---
trigger: always_on
---

Follow Clean Architecture with 3 layers:
- Data layer: repositories, data sources, models (JSON serialization only)
- Domain layer: entities, use cases, abstract repository interfaces (pure Dart, zero Flutter imports)
- Presentation layer: screens, widgets, state management

Folder structure must be feature-first:
lib/
├── core/
│   ├── errors/
│   ├── usecases/
│   ├── theme/
│   └── utils/
├── features/
│   ├── puzzle/
│   │   ├── data/
│   │   ├── domain/
│   │   └── presentation/
│   └── home/
└── main.dart