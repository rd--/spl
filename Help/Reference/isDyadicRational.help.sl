# isDyadicRational

- _isDyadicRational(n/d)_

Answer `true` if _d_ is a power of two, else `false`.

At `Fraction`:

```
>>> 3/16.isDyadicRational
true

>>> 2/3.isDyadicRational
false
```

At `Integer`,
always `true`:

```
>>> 3L.isDyadicRational
true
```

Generate a sequence of dyadic rationals over _(0,x)_ with precision _2ⁿ_.

```
>>> let x = 1L;
>>> let n = 3L;
>>> let m = 2L ^ n;
>>> [0/1 .. x * m].collect { :k |
>>> 	k / m
>>> }
[0/1 1/8 1/4 3/8 1/2 5/8 3/4 7/8 1/1]
```

* * *

See also: Fraction, denominator, isPowerOfTwo, minkowskiQuestionMark

Guides: Integer Functions, Mathematical Functions

References:
_W_
[1](https://en.wikipedia.org/wiki/Dyadic_rational)
