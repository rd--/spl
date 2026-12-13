# isEqualByAtNamedSlots

- _isEqualByAtNamedSlots(o₁, o₂, [n₁ n₂ …], f/2)_

Answer `true` if the objects _o₁_ and _o₂_ are equal,
according to the function _f_,
at each slot in the slot name list _n_.

```
>>> 1J1.isEqualByAtNamedSlots(
>>> 	1J1,
>>> 	['real', 'imaginary'],
>>> 	==
>>> )
true
```

Used to implement `=` and `~` at types where equality depends on some slots but not others.

* * *

See also: =, ~, hasEqualSlots, slotList, slotNameList, uncheckedSlotRead, uncheckedSlotWrite

Guides: Reflection Functions
