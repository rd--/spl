# blend

- _blend(y1, y2, mu, f/3)_
- _blend(y1, y2, mu)_

In the quaternary case,
apply the ternary interpolation function _f_ to interpolate between _y1_ and _y2_ at _mu_,
which should be in _(0,1)_.
In the ternary form of `blend`,
a linear interpolation function is used.

At `Float`:

```
>>> 1.0.blend(9.0, 0.4)
4.2
```

At `Float` with `List` of _mu_:

```
>>> 1.0.blend(5.0, [0.0 0.5 1.0])
[1.0 3.0 5.0]

>>> 1.0.blend(9.0, [0.0 0.2 0.4 0.5 1.0])
[1.0 2.6 4.2 5.0 9.0]
```

At `Fraction`:

```
>>> 1/1.blend(5/1, (0/1 -- 1/1).subdivide(8L))
[1/1 3/2 2/1 5/2 3/1 7/2 4/1 9/2 5/1]
```

At `Float` with nested `List` of _mu_:

```
>>> 1.0.blend(9.0, [0.0 0.2 0.4; 0.5 0.75 1.0])
[
	1.0 2.6 4.2;
	5.0 7.0 9.0
]
```

At `List`:

```
>>> [1.0 2.0 3.0].blend([4.0 4.0 4.0], 0.4)
[2.2 2.8 3.4]
```

At `List` with `List` of _mu_:

```
>>> let y1 = [1 2 3 4];
>>> let y2 = [5 5 5 0];
>>> let mu = [0 0.2 0.4 0.5 1];
>>> y1.blend(y2, mu)
[
	1.0 2.0 3.0 4.0;
	1.8 2.6 3.4 3.2;
	2.6 3.2 3.8 2.4;
	3.0 3.5 4.0 2.0;
	5.0 5.0 5.0 0.0
]
```

* * *

See also: atBlend, linearInterpolation, listInterpolation

Guides: Interpolation Functions

References:
_SuperCollider_
[1](https://doc.sccode.org/Classes/Object.html#-blend)
