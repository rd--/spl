# previousPowerOfTwo

- _previousPowerOfTwo(n)_

Answers largest power of two that is not greater than,
but may be equal to,
the integer _n_.

At `Float`:

```
>>> 300.0.previousPowerOfTwo
256.0

>>> 512.0.previousPowerOfTwo
512.0

>>> (2.0 ^ 1:9).collect { :n |
>>> 	(n - 1.0).previousPowerOfTwo
>>> }
2.0 ^ 0:8
```

At `Integer`:

```
>>> 13L.factorial.previousPowerOfTwo
4294967296L

>>> 4294967296.nthRoot(32)
2

>>> 2 ^ 32
4294967296
```

* * *

See also: bitShift, highBit, isPowerOfTwo, nextPowerOfTwo

Guides: Rounding Functions
