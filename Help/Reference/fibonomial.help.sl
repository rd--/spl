# fibonomial

- _fibonomial(n, k)_

Triangle of Fibonomial coefficients,
OEIS [A010048](https://oeis.org/A010048):

```
>>> 0:7.triangularArray(
>>> 	fibonomial/2
>>> )
[
	1;
	1  1;
	1  1   1;
	1  2   2   1;
	1  3   6   3   1;
	1  5  15  15   5   1;
	1  8  40  60  40   8   1;
	1 13 104 260 260 104  13   1
]
```

Central Fibonomial coefficients,
OEIS [A003267](https://oeis.org/A003267):

```
>>> 0:8.collect { :n |
>>> 	fibonomial(n * 2, n)
>>> }
[
	1 1 6 60 1820 136136 27261234
	14169550626 19344810307020
]
```

Central Fibonomial coefficients,
OEIS [A003268](https://oeis.org/A003268):

```
>>> 2:12.collect { :n |
>>> 	fibonomial(n, n // 2)
>>> }
[
	1 2 6 15 60 260 1820 12376
	136136 1514513 27261234
]
```

Triangle of Fibonomial coefficients modulo three:

```
>>> 0:7.triangularArray(
>>> 	fibonomial/2
>>> ) % 3
[
	1;
	1 1;
	1 1 1;
	1 2 2 1;
	1 0 0 0 1;
	1 2 0 0 2 1;
	1 2 1 0 1 2 1;
	1 1 2 2 2 2 1 1
]
```

Triangle of Fibonomial coefficients modulo three:

~~~spl svg=A
let a = 0:12.triangularArray(
	fibonomial/2
) % 3;
(a.catenate - 1).discretePlot
~~~

![](Help/Image/fibonomial-A.svg)

* * *

See also: fibonacci

Guides: Integer Functions, Integer Sequence Functions

References:
_Mathematica_
[1](https://mathworld.wolfram.com/FibonomialCoefficient.html)
[2](https://mathworld.wolfram.com/CentralFibonomialCoefficient.html),
_W_
[1](https://en.wikipedia.org/wiki/Fibonomial_coefficient)
