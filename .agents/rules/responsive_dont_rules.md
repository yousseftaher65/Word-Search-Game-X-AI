---
trigger: always_on
---

- NEVER use double.infinity for width inside a Column — use constraints.
- NEVER hardcode height values for containers that hold dynamic content.
- NEVER assume the keyboard is not visible — always account for 
  MediaQuery.viewInsetsOf(context).bottom when positioning elements 
  above the keyboard.
- NEVER use Expanded outside of Row/Column/Flex — it will throw.
- NEVER use fixed pixel breakpoints inside widget files — 
  only use AppBreakpoints constants.
- NEVER ignore safe area — always wrap root screens with SafeArea 
  or respect MediaQuery.paddingOf(context).
- NEVER set a fixed font size without going through fontScale() 
  unless it's a decorative/icon font that must never scale.