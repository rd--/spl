# degrees

- _degrees(x)_

At `Float`,
answer a `Quantity` value:

```
>>> 90.0.degrees
Quantity(1/2.pi, 'radians')
```

Threads over lists:

```
>>> [30.0 60.0 120.0].degrees
[1/6 1/3 2/3].pi.radians
```

At `Quantity` and `PlaneAngle`,
use `inDegrees` to answer the value in degrees:

```
>>> 1.5.pi.radians
>>> .inDegrees
270

>>> PlaneAngle(0.5.pi)
>>> .inDegrees
90
```

See also `degree`, which answers the angle in radians directly:

```
>>> 90.degree
0.5.pi

>>> 30.degree
(1 / 6).pi
```

See also `degreesToRadians`:

```
>>> 30.degreesToRadians
(1 / 6).pi

>>> 30.degree
(1 / 6).pi
```

* * *

See also: PlaneAngle, Quantity, degree, radians

Guides: Quantity Functions

References:
_Mathematica_
[1](https://mathworld.wolfram.com/Degree.html)
_W_
[1](https://en.wikipedia.org/wiki/Degree_(angle))
