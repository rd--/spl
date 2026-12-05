# isIeeeInteger

- _isIeeeInteger(x)_

Answer `true` if the `Float` _x_ is an integer.

```
>>> 23.0
>>> .isIeeeInteger
true
```

Answers `true` even if _x_ would answer `false` to `isSmallInteger` and `isInteger`:

```
>>> (2.0 ^ 54.0)
>>> .isIeeeInteger
true

>>> (2.0 ^ 54.0)
>>> .isSmallInteger
false

>>> (2.0 ^ 54.0)
>>> .isInteger
false
```

* * *

See also: Float, SmallInteger, isInteger

Guides: Floating Point Functions
