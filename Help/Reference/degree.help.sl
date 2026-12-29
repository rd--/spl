# degree

- _degree(x)_

At `Number`,
answer _x_ times the constant representing the number of radians in one degree,
approximately equal to _0.01745_.

At `Float`:

```
>>> 1.0.degree
1/180.pi

>>> 360.0.degree
2.pi
```

At `Interval`:

```
>>> (0.0 -- 90.0).degree
(0.0 -- 1/2.pi)
```

One degree is divided into sixty _arc minutes_,
which are in turn divided into sixty _arc seconds_:

```
>>> 1.0.degree
60.0.arcMinute

>>> 1.0.degree
(60.0 * 60.0).arcSecond
```

At `UnivariatePolynomial`,
answer the largest exponent of the polynomial:

```
>>> UnivariatePolynomial[1 2 3]
>>> .degree
2
```

Decimal expansion of sine of 54 degrees,
OEIS [A019863](https://oeis.org/A019863)

```
>>> 54.0.degree.sin
0.809016994374947

>>> 1/2.goldenRatio
0.809016994374947
```

Where supported `degree` is displayed as °.

* * *

See also: angleVector, arcMinute, arcSecond, arcSin, degrees, fromDms, pi, sin, unitDegree

Guides: Mathematical Constants, Polynomial Functions, Trigonometric Functions

References:
_Mathematica_
[1](https://mathworld.wolfram.com/Degree.html)
[2](https://reference.wolfram.com/language/ref/Degree.html)
[3](https://reference.wolfram.com/language/ref/Exponent.html),
_W_
[1](https://en.wikipedia.org/wiki/Degree_(angle))
[2](https://en.wikipedia.org/wiki/Degree_of_a_polynomial)

Unicode: U+00b0 ° Degree Sign

Categories: Math, Constant
