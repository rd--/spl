# functionPlot

- _functionPlot(x, f/1)_

Plot the unary function _f_ over the domain _x_,
which may be discrete or continous.
_f_ may answer a `Number`, a `Complex` or a `List`.

If a list of functions are given,
plot each function atop the previous.

`Interval` is a continuous domain, it is discretized by `functionPlot`.
Plot one cycle of the sine function:

~~~spl svg=A
(0.0 -- 2.pi).functionPlot(sin/1)
~~~

![](Help/Image/functionPlot-A.svg)

Plot a `sin` function, defined as a function literal, over an interval:

~~~spl svg=B
(0.0 -- 15.0).functionPlot { :x |
	2.0 * x.sin + x
}
~~~

![](Help/Image/functionPlot-B.svg)

Function with varying rate of change:

~~~spl svg=C
(0.0 -- 2.pi).functionPlot { :x |
	(15.0 * x.sin).sin
}
~~~

![](Help/Image/functionPlot-C.svg)

Plot range selection:

~~~spl svg=D
(-1.0 -- 1.0).functionPlot { :x |
	(1.0 / x).clip(-10.0, 10.0)
}
~~~

![](Help/Image/functionPlot-D.svg)

Exclude non-real values:

~~~spl svg=E
(-1.0 -- 1.0).functionPlot { :x |
	let y = x.sqrt;
	y.isComplex.if { 0.0 } { y }
}
~~~

![](Help/Image/functionPlot-E.svg)

Function with discontinuities:

~~~spl svg=F
(0.0 -- 100.0).functionPlot { :x |
	x.sqrt.floor
}
~~~

![](Help/Image/functionPlot-F.svg)

Focusing on areas of interest:

~~~spl svg=G
(-1.25 -- 1.25).functionPlot { :x |
	(x ^ 4.0) - (x ^ 2.0) + 1.0
}
~~~

![](Help/Image/functionPlot-G.svg)

Log plot:

~~~spl svg=H
(-4.0 -- 8.0).functionPlot { :x |
	x.gamma.abs.log
}
~~~

![](Help/Image/functionPlot-H.svg)

Zero crossings:

~~~spl svg=I
(0.0 -- 20.0).functionPlot { :x |
	(2.0.sqrt * x).sin + x.sin
}
~~~

![](Help/Image/functionPlot-I.svg)

At `Range`, a discrete domain:

~~~spl svg=J
(1.0 .. 99.0).functionPlot(
	log/1
)
~~~

![](Help/Image/functionPlot-J.svg)

Answering two-dimensional values, plot answer as _x,y_:

~~~spl svg=K
(-1.0.pi -- 1.0.pi).functionPlot { :x |
	[
		x.cos,
		(x * 3.0).sin
	]
}
~~~

![](Help/Image/functionPlot-K.svg)

Answering three-dimensional values, plot answer as _x,y,z_:

~~~spl svg=L
(-1.0.pi -- 1.0.pi).functionPlot { :x |
	[
		(x / 2.0).cos,
		(x * 3.0).sin,
		x.cos
	] + [0.0 0.0 1.5]
}
~~~

![](Help/Image/functionPlot-L.svg)

Answering `Complex` values, plot _real_ and _imaginary_ parts as _x,y_,
a spiral:

~~~spl svg=M
(0.0 -- 1.0).functionPlot { :t |
	t * (2.0.pi * 1.0.i * t).exp
}
~~~

![](Help/Image/functionPlot-M.svg)

At `Range`, a straight line:

~~~spl svg=N
(-3.0 .. 3.0).functionPlot { :x |
	x + x.I
}
~~~

![](Help/Image/functionPlot-N.svg)

At `Range`:

~~~spl svg=O
let n = 15;
1:n.functionPlot { :x |
	let y = x.isEven.if {
		x
	} {
		2.0 * x % n
	};
	(2.0.pi.i * y / n).exp
}
~~~

![](Help/Image/functionPlot-O.svg)

`functionPlot` is a special case of `parametricPlot`,
where the _x_ parameter function is the identity.
A `sin` function:

~~~spl svg=P
(0.0 -- 5.0).functionPlot { :x |
	(x ^ 2.0).sin
}
~~~

![](Help/Image/functionPlot-P.svg)

The same `sin` function at `parametricPlot`:

~~~spl svg=Q
(0.0 -- 5.0).parametricPlot { :u |
	u
} { :u |
	(u ^ 2.0).sin
}
~~~

![](Help/Image/functionPlot-Q.svg)

Plot multiple functions:

~~~spl svg=R
(0.0 -- 1.pi).functionPlot(
	[
		{ :x | x.sin },
		{ :x | (2.0 * x).sin },
		{ :x | (3.0 * x).sin }
	]
)
~~~

![](Help/Image/functionPlot-R.svg)

Plot `sin` and `cos`:

~~~spl svg=S
(0.0 -- 2.pi).functionPlot([sin/1, cos/1])
~~~

![](Help/Image/functionPlot-S.svg)

Plot two `sin` functions:

~~~spl svg=T
(0.0 -- 3.pi).functionPlot(
	[
		{ :x | x.sin + (x / 2.0) },
		{ :x | x.sin + x }
	]
)
~~~

![](Help/Image/functionPlot-T.svg)

Trace over a sphere:

~~~spl svg=U
(0.0 -- 1.pi).functionPlot { :t |
	[
		t.sin * (10.0 * t).cos,
		t.sin * (10.0 * t).sin,
		t.cos
	]
}
~~~

![](Help/Image/functionPlot-U.svg)

Alternating the signs of the reciprocals of positive integers produces a conditionally convergent series,
called the alternating harmonic series:

~~~spl svg=V
1:47.functionPlot { :n |
	(-1 ^ (n + 1)) / n
}
~~~

![](Help/Image/functionPlot-V.svg)

Plot a potential energy equation:

~~~spl svg=W
let lambda = 2.0;
let b = 0.0 - ((2.0 * lambda) - 4.0);
let p = UnivariatePolynomial(
	[9.0 b -1.0 0.0 0.25]
);
(-2.1 -- 2.1).functionPlot(
	p.unaryFunction
)
~~~

![](Help/Image/functionPlot-W.svg)

Plot a helix:

~~~spl svg=X
let r = 2.0;
let c = 1.0;
(0.0 -- 3.0.pi).functionPlot { :t |
	[r * t.cos, r * t.sin, c * t]
}
~~~

![](Help/Image/functionPlot-X.svg)

Plot a trefoil knot:

~~~spl svg=Y
(0.0 -- 2.0.pi).functionPlot { :t |
	let x = t.sin + (2.0 * (2.0 * t).sin);
	let y = t.cos - (2.0 * (2.0 * t).cos);
	let z = 0.0 - (3.0 * t).sin;
	[z x y]
}
~~~

![](Help/Image/functionPlot-Y.svg)

Plot a (2,3)-torus knot:

~~~spl svg=Z
let p = 2.0;
let q = 3.0;
(0.0 -- 2.0.pi).functionPlot { :t |
	let r = p + (q * t).cos;
	let x = r * (p * t).cos;
	let y = r * (p * t).sin;
	let z = (q * t).sin;
	[x z y]
}
~~~

![](Help/Image/functionPlot-Z.svg)

* * *

See also: discreteFunctionPlot, discretePlot, graphPlot, linePlot, matrixPlot, parametricPlot, scatterPlot, surfacePlot

Guides: Plotting Functions

References:
_Mathematica_
[1](https://reference.wolfram.com/language/ref/Plot.html)

Categories: Plotting
