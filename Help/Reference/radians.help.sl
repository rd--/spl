# radians

- _radians(x)_

At `Float`,
answer a `Quantity` value:

```
>>> 2.0.pi.radians
Quantity(2.0.pi, 'radians')
```

Threads over lists:

```
>>> [1/6 1/3 2/3].pi.radians
[30 60 120].degrees
```

At `Quantity` and `PlaneAngle`,
use `inRadians` to answer the value in radians:

```
>>> 270.degrees.inRadians
1.5.pi

>>> PlaneAngle(90.degree).inRadians
1/2.pi
```

* * *

See also: Angle, degrees, radiansToDegrees

Guides: Geometry Functions

References:
_Mathematica_
[1](https://mathworld.wolfram.com/Radian.html),
_W_
[1](https://en.wikipedia.org/wiki/Radian)
