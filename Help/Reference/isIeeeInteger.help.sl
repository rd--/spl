# isIeeeInteger

- _isIeeeInteger(x)_

Answer `true` if the `Float` _x_ is an integer,
even if it would answer `false` to `isSmallInteger` and `isInteger`.

```
>>> 23.0.isIeeeInteger
true

>>> (2.0 ^ 54.0)
>>> .isIeeeInteger
true

>>> (2.0 ^ 54.0)
>>> .isSmallInteger
false

>>> (2.0 ^ 54.0)
>>> .isInteger
```

* * *

See also: Float, SmallInteger, isInteger

Guides: Floating Point Functions
