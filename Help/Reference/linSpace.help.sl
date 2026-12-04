# linSpace

- _linSpace(x1, x2, n)_

Answer _n_ points, the spacing between the points is _(x2-x1)/(n-1)_.
For real values equivalent to `discretize`.

At `Fraction`,
create a `List` of seven evenly spaced points in the interval -5/1 -- 5/1:

```
>>> -5/1.linSpace(5/1, 7L)
[-5/1 -10/3 -5/3 0/1 5/3 10/3 5/1]
```

At `Float`,
create a `List` of seven evenly spaced points in the interval -5.0 -- 5.0:

```
>>> -5.0.linSpace(5.0, 7L)
[-15 -10 -5 0 5 10 15] / 3.0

>>> (-5.0 -- 5.0).discretize(7)
>>> .List
[-15 -10 -5 0 5 10 15] / 3.0
```

At `Complex`, create a `List` of eight evenly spaced points in the interval 1J2 -- 10J10:

```
>>> 1J2.linSpace(10J10, 8)
[
	1.0000J2.0000
	2.2857J3.1429
	3.5714J4.2857
	4.8571J5.4286
	6.1429J6.5714
	7.4286J7.7143
	8.7143J8.8571
	10.000J10.000
]
```

Variants for excluding end point:

```
>>> linSpace(2, 3, 5)
[2 2.25 2.5 2.75 3]

>>> linSpace(2, 2.8, 5)
[2 2.2 2.4 2.6 2.8]

>>> linSpace(2, 3, 6).allButLast
[2 2.2 2.4 2.6 2.8]
```

A parametric equation due to P. Seraji:

~~~spl svg=A
linSpace(0.0, 39.0.pi / 2.0, 1500L).collect { :t |
	let a = t * (t.cos ^ 3.0);
	let b = 9.0 * t * t.cos.abs.sqrt;
	let c = t * (0.2 * t).sin * (4.0 * t).cos;
	[a, b + c]
}.linePlot
~~~

![](Help/Image/linSpace-A.svg)

* * *

See also: discretize, logSpace, subdivide

Guides: Interpolation Functions

References:
_Mathworks_
[1](https://mathworks.com/help/matlab/ref/linspace.html),
_Python_
[1](https://numpy.org/doc/stable/reference/generated/numpy.linspace.html)
