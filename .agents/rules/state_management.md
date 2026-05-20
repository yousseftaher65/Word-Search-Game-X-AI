---
trigger: always_on
---

Use Bloc/Cubit strictly:
- Cubits for simple local UI state (e.g. selected cell, timer display).
- Blocs for complex flows with events (e.g. puzzle generation, word validation).
- States must be immutable. Use copyWith() for updates.
- NEVER put API calls or repository calls inside a widget.
- NEVER use setState() outside of truly isolated, leaf-level UI widgets.
- Bloc/Cubit classes live in presentation/bloc/, not inside widget files.
- Each feature has its own Bloc/Cubit. Never share one Bloc across features.