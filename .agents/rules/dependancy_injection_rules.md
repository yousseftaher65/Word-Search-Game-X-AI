---
trigger: always_on
---

- Use get_it for service locator. Register all dependencies in injection_container.dart.
- Repositories, use cases, data sources, and Blocs are all registered.
- Never instantiate a repository or service directly inside a widget or Bloc.
- Use lazy singletons for repositories and data sources.
- Use factory for Blocs/Cubits (new instance per page).