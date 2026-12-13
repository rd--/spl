# hasEqualSlots

- _hasEqualSlots(x₁, x₂, f/2)_

Answer `true` if the objects _x₁_ and _x₂_ have the same `Type`,
and if each of the slots of _x₁_ equal the corresponding slot of _x₂_,
according to the equality function _f_.

At `Complex`:

```
>>> 2J3.hasEqualSlots(2J3, =)
true
```

At `Fraction`:

```
>>> 2/3.hasEqualSlots(2/3, =)
true
```

the function _f_ may be elided,
in which case it is `=`.

```
>>> 2/3.hasEqualSlots(2/3)
true
```

_Note_: This is a reflective implementation of equality and may be slower than a direct implementation.

* * *

See also: =, ==, hasEqualElements, isEqualBy, isEqualByAtNamedSlots, slotList

Guides: Comparison Functions, Object Functions, Reflection Functions
