# cosDegrees

- _cosDegrees(θ)_

Answer the cosine of _θ_ taken as an angle in degrees.

```
>>> 60.0.cosDegrees
1/2

>>> 45.0.cosDegrees
1 / 2.sqrt

>>> 11.2.cosDegrees
0.980955
```

Threads over lists:

```
>>> [0 30 45 60 90 180].cosDegrees
[1, 3.sqrt / 2, 1 / 2.sqrt, 1/2, 0, -1]
```

Cf. `degree`:

```
>>> 90.0.cosDegrees
0

>>> 90.0.degree.cos
0
```

Decimal expansion of the cube root of the cosine of one degree,
OEIS [A111664](https://oeis.org/A111664):

```
>>> 1.0.cosDegrees.cubeRoot
0.99994922914116059
```

Non-commensurate waves (quasiperiodic function):

~~~spl svg=A
(0.0 -- (20.0 * 360.0)).functionPlot { :x |
	x.cosDegrees + (x * 2.0.sqrt).cosDegrees
}
~~~

![](Help/Image/cosDegrees-A.svg)

* * *

See also: cos, sin, sinDegrees

Guides: Trigonometric Functions

References:
_Mathematica_
[1](https://reference.wolfram.com/language/ref/CosDegrees.html)
