---
trigger: always_on
---

NEVER use build() helper methods inside a widget class.
Instead, always extract every UI section into its own StatelessWidget.

BAD:
  Widget _buildHeader() => Text('Hello');

GOOD:
  class PuzzleHeader extends StatelessWidget {
    const PuzzleHeader({super.key});
    @override Widget build(BuildContext context) => Text('Hello');
  }

Rules:
- Every widget file contains exactly ONE primary widget class.
- All widgets must be const-constructable wherever possible.
- Pass only the data a widget needs — no passing BuildContext down the tree.
- Never put business logic inside a widget. Widgets only call methods on the state/bloc.
- Use RepaintBoundary around the letter grid and animated elements.
- Prefer composition over inheritance for widgets.
- Widget files are named in snake_case matching the class name exactly.