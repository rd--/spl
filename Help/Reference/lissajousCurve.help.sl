# lissajousCurve

- _lissajousCurve(δ, a, b)_

Answer a `Function` implementing the Lissajous, or Bowditch, curve with the specified parameters.
δ is the phase offset of _x_,
_a_ and _b_ are the phase multipliers for _x_ and _y_.

With parameters _a=1,b=2_ (Lemniscate of Gerono):

~~~spl svg=A
(0.0 -- 2.0.pi).functionPlot(
	lissajousCurve(1/2.pi, 1.0, 2.0)
)
~~~

![](Help/Image/lissajousCurve-A.svg)

With parameters _a=3,b=2_:

~~~spl svg=B
(0.0 -- 2.0.pi).functionPlot(
	lissajousCurve(1/2.pi, 3.0, 2.0)
)
~~~

![](Help/Image/lissajousCurve-B.svg)

With parameters _a=3,b=4_ (Lincoln Laboratory):

~~~spl svg=C
(0.0 -- 2.0.pi).functionPlot(
	lissajousCurve(1/2.pi, 3.0, 4.0)
)
~~~

![](Help/Image/lissajousCurve-C.svg)

With parameters _a=5,b=4_:

~~~spl svg=D
(0.0 -- 2.0.pi).functionPlot(
	lissajousCurve(1/2.pi, 5.0, 4.0)
)
~~~

![](Help/Image/lissajousCurve-D.svg)

With parameters _a=1,b=3_ (Australian Broadcasting Corporation):

~~~spl svg=E
(0.0 -- 2.0.pi).functionPlot(
	lissajousCurve(1/2.pi, 1.0, 3.0)
)
~~~

![](Help/Image/lissajousCurve-E.svg)

With parameters _δ=3π/4,a=2,b=3_:

~~~spl svg=F
(0.0 -- 2.0.pi).functionPlot(
	lissajousCurve(3/4.pi, 2.0, 3.0)
)
~~~

![](Help/Image/lissajousCurve-F.svg)

With parameters _a=b=1_ and varying δ,
plot a circle and two ellipses:

~~~spl svg=G
(0.0 -- 2.0.pi).functionPlot(
	[1/4 1/2 3/4].collect { :n |
		lissajousCurve(n.pi, 1.0, 1.0)
	}
)
~~~

![](Help/Image/lissajousCurve-G.svg)

With parameters _a=b_ and _δ=π/2_ a circle:

~~~spl svg=H
(0.0 -- 2.0.pi).functionPlot(
	lissajousCurve(1/2.pi, 1.0, 1.0)
)
~~~

![](Help/Image/lissajousCurve-H.svg)

Matrix of lisajous curves:

~~~spl svg=I
[1 1; 1 2; 1 3; 2 3; 3 5].collect { :p |
	[0, 1/4 .. 1/2].pi.collect { :delta |
		(-1.0.pi -- 1.0.pi).functionPlot(
			lissajousCurve(delta, p[1], p[2])
		)
	}
}.PlotSet
~~~

![](Help/Image/lissajousCurve-I.svg)

Evaluate symbolically:

```
>> let f/1 = lissajousCurve(`δ`, `a`, `b`);
>> f(`t`)
[(sin (+ (* a t) δ)), (sin (* b t))]
```

* * *

See also: botanicCurve, butterflyCurve, harmonographCurve, hypotrochoid, sin

Guides: Curve Functions

References:
_Mathematica_
[1](https://mathworld.wolfram.com/LissajousCurve.html),
_W_
[1](https://en.wikipedia.org/wiki/Lissajous_curve)
