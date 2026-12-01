# tanh

- _tanh(x)_

Answer the hyperbolic tangent of the number _x_.

At `Float`:

```
>>> 2.2.tanh
0.975743

>>> 2.0.arcCosh.tanh
0.866025
```

In terms of `sinh` and `cosh`:

```
>>> let z = 2.2;
>>> z.sinh / z.cosh
z.tanh
```

`tanh` can take complex number inputs:

```
>>> 2.5J1.tanh
1.00555J0.0123221
```

Threads elementwise over lists and matrices:

```
>>> [1.2 1.5 1.8].tanh
[0.83365 0.90515 0.94681]
```

Value at `Infinity`:

```
>>> Infinity.tanh
1
```

`zero` of `tanh`:

```
>>> 0.0.tanh
0.0
```

At purely imaginary number:

```
>>> 0.2I.pi.tanh
(5 - (2 * 5.sqrt)).sqrt.I
```

Continued fraction expansion,
OEIS [A004273](https://oeis.org/A004273):

```
>>> 1.0.tanh.continuedFraction(10)
[0 1 3 5 7 9 11 13 15 17]
```

`tanh` is a form of distortion:

~~~spl syn=A
sinOsc(
	[440 441],
	0
).tanh * sinOsc(
	[0.1 0.25],
	0
) * 0.1
~~~

Increase amplitude over time:

~~~spl syn=B
let e = xLine(0.1, 10, 10);
let o = sinOsc(500, 0);
(o * e).tanh * 0.25
~~~

Plot over a subset of the reals:

~~~spl svg=A
(-4.0 -- 4.0).functionPlot(tanh/1)
~~~

![](Help/Image/tanh-A.svg)

Plot `tanh` alongside a Padé approximation:

~~~spl svg=B
(-1.pi -- 1.pi).functionPlot(
	[
		tanh/1,
		tanhApproximation/1
	]
)
~~~

![](Help/Image/tanh-B.svg)

Plot a nonlinear function:

~~~spl svg=C
(-1.pi -- 1.pi).functionPlot { :x |
	tanh(x - (0.2 * tanh(5 * x)))
}
~~~

![](Help/Image/tanh-C.svg)

Plot a tractrix pursuit curve:

~~~spl svg=D
(0.0 -- 4.0).functionPlot { :x |
	[x - x.tanh, x.sech]
}
~~~

![](Help/Image/tanh-D.svg)

Plot `tanh` alongside a simple approximation suitable for use as a non-linear distortion function:

~~~spl svg=E
(-1.pi -- 1.pi).functionPlot(
	[
		tanh/1,
		{ :x |
			let a = 27 + x.square;
			let b = 27 + (9 * x.square);
			x * a / b
		}
	]
)
~~~

![](Help/Image/tanh-E.svg)

* * *

See also: arcTanh, coth, sinh, sobolevaModifiedTanh, tan

Guides: Hyperbolic Functions, Sigmoid Functions

References:
_Mathematica_
[1](https://mathworld.wolfram.com/HyperbolicTangent.html)
[2](http://reference.wolfram.com/language/ref/Tanh.html),
_W_
[1](https://en.wikipedia.org/wiki/Hyperbolic_tangent)
