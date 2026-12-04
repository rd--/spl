# log10

- _log10(x)_

Answers the base-10 logarithm of the number _x_,
_log₁₀(x)_,
also called the common logarithm.

At `Float`:

```
>>> (10.0 ^ 6.0).log10
6.0

>>> 5.0.log10
0.69897

>>> (2.0.log10, 2.0.log(10L))
(0.30103, 0.30103)

>>> 1.75.log10
0.243038

>>> 0.0.log10
(0.0 - Infinity)

>>> let n = system.nextRandomFloat;
>>> n.log10
(n.log / 10.log)
```

At `Fraction`:

```
>>> 7/4.log10
0.243038
```

At `Float`,
compare with `log` with base ten:

```
>>> 1000.log10
3

>>> 1000.log(10) < 3
true

>>> 1000.log / 10.log < 3
true
```

Threads over lists:

```
>>> [0.01 0.1 1 10 100 1000].log10
[-2 -1 0 1 2 3]

>>> [1 2.5 5 7.5 10 25 50 75 100].log10.round
[0 0 1 1 1 1 2 2 2]
```

Decimal expansion of _log₁₀(2)_,
OEIS [A007524](https://oeis.org/A007524):

```
>>> 2.log10
0.301029995663981
```

Decimal expansion of common logarithm of _e_,
OEIS [A002285](https://oeis.org/A002285):

```
>>> 1.e.log10
0.4342944819032518
```

Plot over a subset of the reals:

~~~spl svg=A
(0.01 -- 5).functionPlot(log10/1)
~~~

![](Help/Image/log10-A.svg)

* * *

See also: ^, integerExponent, log, log2, power, powerRange, realExponent

Guides: Mathematical Functions

References:
_Mathematica_
[1](https://mathworld.wolfram.com/CommonLogarithm.html)
[2](https://reference.wolfram.com/language/ref/Log10.html),
_Tc39_
[1](https://tc39.es/ecma262/multipage/numbers-and-dates.html#sec-math.log10),
_W_
[1](https://en.wikipedia.org/wiki/Common_logarithm)
