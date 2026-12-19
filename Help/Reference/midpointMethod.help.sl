# midpointMethod

- _midpointMethod(f/2, y0, x0, x1, h)_

Apply the midpoint method for solving an ordinary differential equation.
Answer two lists, _x_ and _y_, of values at each time step.
The initial value is _y0_.
The start time is _x0_, the end time is _x1_ and the step size is _h_.

_y′=y,y(0)=1_ with _h=1.0_ & _h=0.0125_:

```
>>> { :x :y |
>>> 	y
>>> }.midpointMethod(1.0, 0.0, 4.0, 1.0)
[
	0.0  1.0  2.00   3.000  4.0000;
	1.0  2.5  6.25  15.625 39.0625
]

>>> let [_, y] = { :x :y |
>>> 	y
>>> }.midpointMethod(
>>> 	1.0, 0.0, 4.0, 0.0125
>>> );
>>> y.last
54.59252

>>> 1.0.e ^ 4.0
54.59815
```

* * *

See also: eulerMethod, rungeKuttaMethod

Guides: Numerical Methods

References:
_W_
[1](https://en.wikipedia.org/wiki/Midpoint_method)
