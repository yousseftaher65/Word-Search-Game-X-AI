---
trigger: always_on
---

Routing Structure:
- All routes are defined in a single AppRouter class in core/router/.
- AppRouter is a class with a static final GoRouter router getter.
- NEVER use Navigator.push() or Navigator.pop() anywhere in the codebase.
- NEVER hardcode route strings inline. All paths live in a dedicated AppRoutes 
  constants class.
- NEVER create any routes files or router folders in any Feature

Example:
  class AppRoutes {
    static const home = '/';
    static const game = '/game';
    static const result = '/game/result';
  }

Route Definition Rules:
- Each feature's routes are defined in their own RouteConfig file 
  (e.g. puzzle_routes.dart) and composed into AppRouter.
- Use GoRoute for simple screens, ShellRoute for screens sharing 
  a bottom nav shell.
- All route params are typed. Never read queryParameters as raw 
  strings in widgets — map them to a typed RouteArgs class immediately.
- Pass complex objects via extra, never flatten them into query params.

Navigation Rules:
- Widgets never call context.go() or context.push() directly.
- Navigation is triggered from the Bloc/Cubit via a NavigationService 
  abstraction, or via a callback passed down to the widget.
- Use context.goNamed() always — never context.go('/hardcoded/path').
- Redirect logic (auth guards, onboarding checks) lives only in the 
  redirect callback inside AppRouter, never in widgets.
- For nested navigation within a feature, use StatefulShellRoute 
  to preserve state across tabs.

Named Routes:
  class AppRoutes {
    static const homeName = 'home';
    static const gameName = 'game';
    static const resultName = 'result';
  }

  context.goNamed(AppRoutes.gameName, extra: PuzzleArgs(topic: topic));

Error Handling:
- Always define an errorBuilder in GoRouter for unknown routes.
- The 404 screen is a dedicated NotFoundScreen widget, not an inline builder.