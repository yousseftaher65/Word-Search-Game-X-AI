---
trigger: always_on
---

- ALL sizes, spacing, font sizes, and grid dimensions are responsive.
- Never use hardcoded pixel values directly in widget files.
- Use AppResponsive methods to get scaled values at the point of use.
- AppResponsive reads from context using MediaQuery.sizeOf() — 
  never store screen size in a global variable.