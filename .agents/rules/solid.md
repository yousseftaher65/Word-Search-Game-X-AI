---
trigger: always_on
---

S — Every class has one reason to change. No God widgets. No God blocs.
O — Extend behavior via new classes, not by editing existing ones. Use abstract classes.
L — Subtypes must be substitutable for their base types without breaking behavior.
I — Never force a class to implement methods it doesn't use. Split large interfaces.
D — High-level modules never import low-level ones directly. Always depend on abstractions (abstract classes / interfaces), inject via constructor.