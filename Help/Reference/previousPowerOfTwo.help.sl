# previousPowerOfTwo

- _previousPowerOfTwo(n)_

Answers largest power of two that is not greater than,
but may be equal to,
the integer _n_.

At `Integer`:

```
>>> 300L.previousPowerOfTwo
256L

>>> 512L.previousPowerOfTwo
512L

>>> (2 ^ 1:9).collect { :n |
>>> 	(n - 1).previousPowerOfTwo
>>> }
2 ^ 0:8

>>> 13L.factorial.previousPowerOfTwo
4294967296L

>>> 4294967296L.nthRoot(32L)
2.0

>>> 2L ^ 32L
4294967296L
```

* * *

See also: bitShift, highBit, isPowerOfTwo, nextPowerOfTwo

Guides: Rounding Functions
