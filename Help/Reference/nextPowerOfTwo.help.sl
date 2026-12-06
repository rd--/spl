# nextPowerOfTwo

- _nextPowerOfTwo(n)_

Answers the next power of two greater than or equal to the integer _n_.

At `Integer`:

```
>>> 300L.nextPowerOfTwo
512L

>>> 512L.nextPowerOfTwo
512L

>>> (2 ^ 0:8).collect { :n |
>>> 	(n + 1).nextPowerOfTwo
>>> }
2 ^ 1:9

>>> 13L.factorial.nextPowerOfTwo
8589934592L

>>> 8589934592L.nthRoot(33L)
2.0

>>> 2L ^ 33L
8589934592L
```

* * *

See also: bitShift, highBit, isPowerOfTwo, previousPowerOfTwo

Guides: Bitwise Functions, Integer Functions, Rounding Functions
