# demoteInteger

- _demoteInteger(x)_

Convert `Integer` _x_ to a `Float` if _x_ is a small integer value,
else `identity`.
This is unlike `SmallInteger` in that it does not `error` if _x_ cannot be demoted.

```
>>> let x = demoteInteger(23L);
>>> (x, x.isFloat, x.isSmallInteger)
(23.0, true, true)

>>> let x = demoteInteger(2L ^ 54L);
>>> (x, x.isInteger)
(18014398509481984L, true)
```

* * *

See also: Float, Integer, SmallInteger

Guides: Integer Functions
