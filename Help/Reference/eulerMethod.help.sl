# eulerMethod

- _eulerMethod(f/2, y0, x0, x1, h)_

Apply the forward Euler method for solving an ordinary differential equation.
Answer two lists, _x_ and _y_, of values at each time step.
The initial value is _y0_.
The start time is _x0_, the end time is _x1_ and the step size is _h_.

_y′=y,y(0)=1_ with _h=1.0_ & _h=0.0125_:

```
>>> { :t :y |
>>> 	y
>>> }.eulerMethod(1, 0, 4, 1)
[
	0  1  2  3  4;
	1  2  4  8 16
]

>>> { :t :y |
>>> 	y
>>> }.eulerMethod(1, 0, 4, 0.0125)
>>> .collect(last/1)
[4.0 53.26111]

>>> 1.0.e ^ 4.0
54.592516
```

Solve and plot a first-order ordinary differential equation:

~~~spl svg=A
let [_, y] = { :x :y |
	y * (x + y).cos
}.eulerMethod(1, 0, 30, 0.05);
y.linePlot
~~~

![](Help/Image/eulerMethod-A.svg)

Newton’s cooling law, with initial value 100, and with time running from 0 to 100 in steps of 2, downsampled:

```
>>> { :x :y |
>>> 	-0.07 * (y - 20)
>>> }.eulerMethod(100, 0, 100, 2)
>>> .transpose
>>> .downsample(5)
[
	  0 100.000;
	 10  57.634;
	 20  37.704;
	 30  28.328;
	 40  23.918;
	 50  21.843;
	 60  20.867;
	 70  20.408;
	 80  20.192;
	 90  20.090;
	100  20.042
]
```

Newton’s cooling law, with initial value 100, and with time running from 0 to 100 in steps of 2, downsampled:

~~~spl svg=B
let [_, y] = { :x :y |
	-0.07 * (y - 20)
}.eulerMethod(100, 0, 100, 2);
y.linePlot
~~~

![](Help/Image/eulerMethod-B.svg)

Compare to analytic solution:

~~~spl svg=C
(0, 2 .. 100).functionPlot { :t |
	(20 + (80 * (-0.07 * t).exp))
}
~~~

![](Help/Image/eulerMethod-C.svg)

Count Euler iterations across integer intervals for the
Ocagne recursion for the Farey sequence of a given order (Guthery 2011, p.217):

~~~spl svg=D
let n = 229.0 * 541.0;
let [_, y] = { :x :y |
	let a = y.fractionalPart;
	let b = (n / y).fractionalPart;
	1.0 - (a * (1.0 - b))
}.eulerMethod(1.0, 0.0, 215.0, 0.1);
y.split { :i :j |
	i.floor = j.floor
}.collect(size/1).scatterPlot
~~~

![](Help/Image/eulerMethod-D.svg)

* * *

See also: midpointMethod, rungeKuttaMethod

Guides: Numerical Methods

References:
_Mathematica_
[1](https://mathworld.wolfram.com/EulerForwardMethod.html)
[2](https://reference.wolfram.com/language/ref/NDSolve.html),
_W_
[1](https://en.wikipedia.org/wiki/Euler_method)
