# cos

- _cos(x)_

Answers the cosine of the number _x_.

```
>>> 1/6.pi.cos
3.sqrt / 2

>>> 1/5.pi.cos
(1 + 5.sqrt) / 4

>>> 30.degree.cos
3.sqrt / 2

>>> 1.2.cos
0.362358
```

Zeroes and ones:

```
>>> [0 1 2].pi.cos
[1 -1 1]

>>> [-1/2 1/2].pi.cos
[0 0]
```

Definition:

```
>>> let z = 0.65;
>>> (z.I.exp + -z.I.exp) / 2
z.cos
```

`cos` can take `Complex` number inputs:

```
>>> 2.5J1.cos
-1.23623J-0.70333

>>> let rho = 5;
>>> let phi = 0.927295;
>>> phi.sin * 1I + phi.cos * rho
3J4
```

Threads elementwise over lists and matrices:

```
>>> [1.2 1.5 1.8].cos
[0.36236 0.07074 -0.22720]
```

Fixed point:

```
>>> 0.7390851332.cos
0.7390851332
```

The inverse is `arcCos`:

```
>>> 1.cos.arcCos
1
```

List of _y_-coordinates of point moving in clockwise square spiral,
OEIS [A268038](https://oeis.org/A268038):

```
>>> let f = { :n |
>>> 	(n = 0).if {
>>> 		0
>>> 	} {
>>> 		let a = 4 * (n - 1) + 1;
>>> 		let b = a.sqrt.floor % 4;
>>> 		f(n - 1) + cos(b.pi / 2)
>>> 	}
>>> };
>>> 0:74.collect(f/1).round
[
	 0  0 -1 -1 -1  0  1  1  1  1
	 0 -1 -2 -2 -2 -2 -2 -1  0  1
	 2  2  2  2  2  2  1  0 -1 -2
	-3 -3 -3 -3 -3 -3 -3 -2 -1  0
	 1  2  3  3  3  3  3  3  3  3
	 2  1  0 -1 -2 -3 -4 -4 -4 -4
	-4 -4 -4 -4 -4 -3 -2 -1  0  1
	 2  3  4  4  4
]
```

Nonnegative integers for which _cos(n)_ is positive,
OEIS [A131503](https://oeis.org/A131503):

```
>>> 0:27.select { :n | n.cos > 0 }
[0 1 5 6 7 11 12 13 14 18 19 20 24 25 26]
```

Plot over a subset of the reals:

~~~spl svg=A
(0.0 -- 2.pi).functionPlot(cos/1)
~~~

![](Help/Image/cos-A.svg)

Increasing amplitude:

~~~spl svg=B
(0.0 -- 16.pi).functionPlot { :u | u * u.cos }
~~~

![](Help/Image/cos-B.svg)

Noncommensurate waves (quasiperiodic function):

~~~spl svg=C
(0.0 -- 16.pi).functionPlot { :x |
	x.cos + (x * 2.sqrt).cos
}
~~~

![](Help/Image/cos-C.svg)

Spiral:

~~~spl svg=D
(0.0 -- 6.pi).subdivide(200).collect { :t |
	[
		t / 1.pi * t.cos,
		t / 1.pi * t.sin
	]
}.Line
~~~

![](Help/Image/cos-D.svg)

Plot `cos` alongside a Padé approximation:

~~~spl svg=E
(-1.pi -- 1.pi).functionPlot([
	cos/1,
	cosApproximation/1
])
~~~

![](Help/Image/cos-E.svg)

Chirp signal:

~~~spl svg=F
(1 .. 100).functionPlot { :i |
	((i / 4) + (i / 20).square).cos
}
~~~

![](Help/Image/cos-F.svg)

Phase warping and amplitude modulation:

~~~spl svg=G
(0.0 -- 1.0).functionPlot { :x |
	let p = 50 * (x ^ x);
	let a = 1 / ((2 * x) + 1);
	p.cos * a
}
~~~

![](Help/Image/cos-G.svg)

Nearest integer to _cos(n)_,
OEIS [A000484](https://oeis.org/A000484):

~~~spl svg=H oeis=A000484
0:85.cos.round
.discretePlot
~~~

![](Help/Image/cos-H.svg)

_⌊(cos(n))_,
OEIS [A000480](https://oeis.org/A000480):

~~~spl svg=I oeis=A000480
0:85.cos.floor
.discretePlot
~~~

![](Help/Image/cos-I.svg)

Calculate 41 samples
(approximately 1/200 seconds or 5 milliseconds)
of an _f=400Hz_ cosine wave, sampled at _fs=8kHz_:

~~~spl svg=J
let x = [0.0 .. 40.0];
let fs = 8000.0;
let f = 400.0;
let y = (2.0.pi * f * x / fs).cos;
y.discretePlot
~~~

![](Help/Image/cos-J.svg)

* * *

See also: arcCos, arcCosh, cosh, sec, sin, tan

Guides: Trigonometric Functions

References:
_Csound_
[1](https://csound.com/docs/manual/cos.html),
_Mathematica_
[1](https://mathworld.wolfram.com/Cosine.html)
[2](https://reference.wolfram.com/language/ref/Cos.html),
_Mathworks_
[1](https://mathworks.com/help/matlab/ref/double.cos.html),
_OEIS_
[1](https://oeis.org/A268038),
_Smalltalk_
5.6.7.5,
_W_
[1](https://en.wikipedia.org/wiki/Cosine)
