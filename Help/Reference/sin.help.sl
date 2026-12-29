# sin

- _sin(z)_

Answers the sin of _z_.

```
>>> 1/3.pi.sin
3.sqrt / 2

>>> 1/5.pi.sin
((5 / 8) - (5.sqrt / 8)).sqrt

>>> 60.degree.sin
3.sqrt / 2

>>> 18.degree.sin
1 / (5.sqrt + 1)

>>> 1/2.pi.sin
1
```

Definition:

```
>>> let z = 0.65;
>>> (z.I.exp - -z.I.exp) / 2I
z.sin
```

Prefix notation:

```
>>> sin(1.2)
0.932039
```

`sin` can take `Complex` number inputs:

```
>>> 2.5J1.sin
0.923491J-0.941505

>>> let a = 2.5;
>>> let b = 1;
>>> (a.sin * b.cosh) + (a.cos * b.sinh).I
2.5J1.sin
```

Calculate the sine of the complex angles in a vector:

```
>>> [-1I, 1.pi.J(0.5.pi), -1J4].sin
[0.0000J-1.1752 0.0000J-2.3013 -22.9791J14.7448]
```

Threads elementwise over lists and matrices:

```
>>> [1.2 1.5 1.8].sin
[0.932039 0.997495 0.973848]

>>> [1/6 1/3 1/2].pi.sin
[0.5 0.866 1]
```

Values of `sin` at fixed points:

```
>>> 0:6.collect { :n |
>>> 	(n / 6).pi.sin
>>> }
[0, 1 / 2, 3.sqrt / 2, 1, 3.sqrt / 2, 1 / 2, 0]
```

`sin` is an odd function:

```
>>> let n = (0.0 -- 2.pi).randomElement;
>>> -n.sin
n.sin.negate
```

`sin` has the mirror property:

```
>>> let n = (0.0 -- 2.pi).randomElement.J(1);
>>> n.conjugate.sin
n.sin.conjugate
```

Fixed point:

```
>>> 0.sin
0
```

The inverse is `arcSin`:

```
>>> 1.sin.arcSin
1
```

Maclaurin series:

```
>>> 0.5.sin
0.479426

>>> let x = 0.5;
>>> 0L:23.sum { :n |
>>> 	let m = (2 * n) + 1;
>>> 	let c = (-1 ^ n) / m.!;
>>> 	c * (x ^ m)
>>> }
0.479426
```

List of _x_-coordinates of point moving in clockwise square spiral,
OEIS [A174344](https://oeis.org/A174344):

```
>>> let f = { :n |
>>> 	(n = 0).if {
>>> 		0
>>> 	} {
>>> 		let a = 4 * (n - 1) + 1;
>>> 		let b = a.sqrt.floor % 4;
>>> 		f(n - 1) + sin(b.pi / 2)
>>> 	}
>>> };
>>> 0:74.collect(f/1)
[
	 0  1  1  0 -1 -1 -1  0  1  2
	 2  2  2  1  0 -1 -2 -2 -2 -2
	-2 -1  0  1  2  3  3  3  3  3
	 3  2  1  0 -1 -2 -3 -3 -3 -3
	-3 -3 -3 -2 -1  0  1  2  3  4
	 4  4  4  4  4  4  4  3  2  1
	 0 -1 -2 -3 -4 -4 -4 -4 -4 -4
	-4 -4 -4 -3 -2
]
```

Almost integer:

```
>>> 11.sin
-0.99999

>>> (1 - 22.cos) / 2
0.99998
```

Plot over a subset of the reals:

~~~spl svg=A
(0.0 -- 2.pi).functionPlot(sin/1)
~~~

![](Help/Image/sin-A.svg)

Noncommensurate waves (quasiperiodic function):

~~~spl svg=B
(0.0 -- 16.pi).functionPlot { :x |
	x.sin + (x * 2.sqrt).sin
}
~~~

![](Help/Image/sin-B.svg)

Draw the `sin` function at integer points:

~~~spl png=C
{ :x :y |
	(x * y).sin
}.table(-40:40, -40:40).abs.Greymap
~~~

![](Help/Image/sin-C.png)

Plot `sin` alongside a Padé approximation:

~~~spl svg=D
(-1.pi -- 1.pi).functionPlot([
	sin/1,
	sinApproximation/1
])
~~~

![](Help/Image/sin-D.svg)

Lissajous figure:

~~~spl svg=E
(0.0 -- 2.pi).parametricPlot(
	sin/1,
	{ :x | (x * 2).sin }
)
~~~

![](Help/Image/sin-E.svg)

Approximate the almost nowhere differentiable Riemann–Weierstrass function:

~~~spl svg=F
(0.0 -- 2.pi).functionPlot { :x |
	1:12.collect { :j |
		(j ^ 2 * x).sin / (j ^ 2)
	}.sum
}
~~~

![](Help/Image/sin-F.svg)

Intensity of the Fraunhofer diffraction pattern of a circular aperture versus diffraction angle:

~~~spl svg=G
(0.01 -- 1/2.pi).functionPlot { :theta |
	let a = 2.besselJ(10 * theta.sin);
	let b = 10 * theta.sin;
	2 * (a / b).square
}
~~~

![](Help/Image/sin-G.svg)

Plot over a subset of the complexes:

~~~spl png=H
[-4J-2 4J2].complexPlot(sin/1)
~~~

![](Help/Image/sin-H.png)

Plot of complex `sin` function:

~~~spl png=I
[-5J-5 5J5].complexPlot { :z |
	(z.sin ^ 3) / ((z + 1) ^ 4)
}
~~~

![](Help/Image/sin-I.png)

Plot with increasing density:

~~~spl svg=J
(0.005 -- 0.025).subdivide(300)
.collect { :x |
	(1 / x).sin
}.scatterPlot
~~~

![](Help/Image/sin-J.svg)

Plot simple sine & cosine curve by R.Cabello:

~~~spl svg=K
(0.0 -- 20.pi).functionPlot { :t |
	[
		sin(t * 0.7).sin,
		cos(t * 0.3).cos,
		sin(t * 0.2).sin
	]
}
~~~

![](Help/Image/sin-K.svg)

Nearest integer to _sin(n)_,
OEIS [A000494](https://oeis.org/A000494):

~~~spl svg=L oeis=A000494
0:200.sin.round.discretePlot
~~~

![](Help/Image/sin-L.svg)

_⌊(sin(n))_,
OEIS [A000493](https://oeis.org/A000493):

~~~spl svg=M oeis=A000493
0:85.sin.floor.discretePlot
~~~

![](Help/Image/sin-M.svg)

A digitized pure tuning tone,
sampled at standard settings for consumer audio,
OEIS [A320277](https://oeis.org/A320277):

~~~spl svg=N oeis=A320277
0:101.collect { :n |
	let p = 2.pi * (440 / 44100) * n;
	(p.sin * 32767).floor
}.discretePlot
~~~

![](Help/Image/sin-N.svg)

Interference pattern for pure tones at relative frequencies _480:477_:

~~~spl svg=O
let x = (0.0 -- 16.pi).discretize(200);
let a = (48.0 * x).sin;
let b = (47.7 * x).sin;
[a, b, (a + b) / 2].signalPlot
~~~

![](Help/Image/sin-O.svg)

Plot _sin(x)/x_,
the limit at _x=0_ is `one`:

~~~spl svg=P
(-1.0 -- 1.0).functionPlot { :x |
	x.sin / x
}
~~~

![](Help/Image/sin-P.svg)

Number of positive integers _k_,
_k<n_,
where _|sin(k)|_ is less than _|sin(n)|_,
OEIS [A141332](https://oeis.org/A141332):

~~~spl svg=Q oeis=A141332
1:115.collect { :n |
	let m = n - 1;
	1:m.collect { :k |
		k.sin.abs < n.sin.abs
	}.boole.sum
}.scatterPlot
~~~

![](Help/Image/sin-Q.svg)

* * *

See also: arcSin, cos, csc, haversine, sinDegrees, sinh, tan

Guides: Trigonometric Functions

References:
_Csound_
[1](https://csound.com/docs/manual/sin.html),
_Mathematica_
[1](https://mathworld.wolfram.com/Sine.html)
[2](https://reference.wolfram.com/language/ref/Sin.html),
_Mathworks_
[1](https://mathworks.com/help/matlab/ref/double.sin.html),
_OEIS_
[1](https://oeis.org/A174344),
_Smalltalk_
5.6.7.13,
_W_
[1](https://en.wikipedia.org/wiki/Sine)
[2](https://en.wikipedia.org/wiki/Sine_and_cosine)
