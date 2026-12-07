# isBitwise

- _isBitwise(x)_

Predicate to test if a value implements bitwise operations.

At `Float`:

```
>>> 23.0.isBitwise
true

>>> 3.141.isBitwise
false
```

At `Float` only 31-bit integer values answer `true`:

```
>>> 2.0 ^ 31.0 - 1.0
2_147_483_647.0

>>> (2.0 ^ 31.0 - 1.0).isBitwise
true

>>> -2.0 ^ 31.0
-2_147_483_648.0

>>> (-2.0 ^ 31.0).isBitwise
true
```

C.f. at `Integer`:

```
>>> 2_166_136_261.0.isBitwise
false

>>> 2_166_136_261L.isBitwise
true
```

* * *

See also: Binary

Guides: Bitwise Functions
