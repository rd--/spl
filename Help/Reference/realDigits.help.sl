# realDigits

- _realDigits(n, base=10, size=15)_

Answer a list of the digits in the approximate real number _n_,
together with the number of digits that are to the left of the decimal point.

Answer list of digits and exponent:

```
>>> 123.55555.realDigits(10L, 10L)
[[1 2 3 5 5 5 5 5 0 0], 3]

>>> 123.4567890123456
>>> .realDigits(10L, 16L)
[[1 2 3 4 5 6 7 8 9 0 1 2 3 4 5 6], 3]
```

Sign is ignored:

```
>>> -3.141.realDigits(10L, 4L)
[[3 1 4 1], 1]

>>> -3.141D.realDigits(10L, 4)
[[3 1 4 1], 1]
```

A number that answers the same list of digits,
with a different exponent:

```
>>> 0.000012355555.realDigits(10, 10)
[[1 2 3 5 5 5 5 5 0 0], -4]
```

Digits of π in base ten:

```
>>> 1.pi.realDigits(10, 15)
[[3 1 4 1 5 9 2 6 5 3 5 8 9 7 9], 1]
```

At `Fraction`:

```
>>> 3/7.realDigits(10L, 12L)
[[4 2 8 5 7 1 4 2 8 5 7 1], 0]

>>> 3/7.decimalPeriod
6
```

Digits of 19/7 in base ten:

```
>>> 19/7.realDigits(10L, 15L)
[[2 7 1 4 2 8 5 7 1 4 2 8 5 7 1], 1]

>>> 19/7.decimalPeriod
6
```

At `Decimal`:

```
>>> 3.14159D.realDigits
[[3 1 4 1 5 9], 1]

>>> 3.14159.realDigits(10L, 6L)
[[3 1 4 1 5 9], 1]

>>> 0.00100D.realDigits
[[1 0 0], -2]

>>> 0.00100.realDigits(10L, 3L)
[[1 0 0], -2]
```

At `zero` and `one`:

```
>>> 0.realDigits(10, 4)
[[0 0 0 0], 1]

>>> 1.realDigits(10, 4)
[[1 0 0 0], 1]

>>> 0.000D.realDigits(10, 4)
[[0 0 0 0], 1]

>>> 1.000D.realDigits(10, 4)
[[1 0 0 0], 1]

>>> 0.000D.realDigits
[[0 0 0 0], 1]

>>> 1.000D.realDigits
[[1 0 0 0], 1]
```

The base-three expansion of `pi`
OEIS [A004602](https://oeis.org/A004602):

```
>>> 1D.pi(104)
>>> .realDigits(3L, 99)
>>> .first
[
	1 0 0 1 0 2 1 1 0 1 2 2 2 2 0 1 0 2 1 1
	0 0 2 1 1 1 1 1 0 2 2 1 2 2 2 2 2 0 1 1
	1 2 0 1 2 1 2 1 2 1 2 0 0 1 2 1 1 0 0 1
	0 0 1 0 1 2 2 2 0 2 2 2 1 2 0 1 2 0 1 2
	1 1 1 2 1 0 1 2 1 0 1 1 2 0 0 2 2 0 1
]
```

* * *

See also: fromDigits, integerDigits

Guides: Mathematical Functions

References:
_Mathematica_
[1](https://reference.wolfram.com/language/ref/RealDigits.html)
