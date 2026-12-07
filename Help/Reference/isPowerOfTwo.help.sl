# isPowerOfTwo

- _isPowerOfTwo(n)_

Answers `true` if the integer _n_ is a power of two, else `false`.

```
>>> 8L.isPowerOfTwo
true

>>> 1:999.select(isPowerOfTwo/1)
[1 2 4 8 16 32 64 128 256 512]
```

At `zero`:

```
>>> 0.isPowerOfTwo
false
```

At `Fraction`:

```
>>> [23/1 64/1].collect(isPowerOfTwo/1)
[false true]
```

At `Integer`:

```
>>> 13.factorial.isPowerOfTwo
false

>>> (2L ^ 268_314L).isPowerOfTwo
true
```

`Float` values must answer `true` for `isBitwise`:

```
>>> let x = (2.0 ^ 13.0);
>>> (x.isBitwise, x.isPowerOfTwo)
(true, true)

>>> (2.0 ^ 32.0).isBitwise
false

>>> {
>>> 	(2.0 ^ 32.0).isPowerOfTwo
>>> }.hasError
true
```

* * *

See also: isDyadicRational, isPoliteNumber, nextPowerOfTwo, previousPowerOfTwo

Guides: Integer Functions, Mathematical Functions, Predicate Functions
