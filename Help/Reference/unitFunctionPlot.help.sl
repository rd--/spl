# unitFunctionPlot

- _unitFunctionPlot(f/1, n=100)_

Plot the unit function _f_ over _n_ places.
A unit function, in this context, is a function where both the domain and range are _0,1_.

Unit sine function:

~~~spl svg=A
{ :x |
	(2 * x).pi.sin * 0.5 + 0.5
}.unitFunctionPlot
~~~

![](Help/Image/unitFunctionPlot-A.svg)

Unit sine window:

~~~spl svg=B
{ :x |
	(2 * (x - 0.25)).pi.sin * 0.5 + 0.5
}.unitFunctionPlot
~~~

![](Help/Image/unitFunctionPlot-B.svg)


Unit half sine ramp, ascending:

~~~spl svg=C
{ :x |
	(x - 0.5).pi.sin * 0.5 + 0.5
}.unitFunctionPlot
~~~

![](Help/Image/unitFunctionPlot-C.svg)

Unit quarter sine ramp,
ascending,
first quadrant,
convex curve:

~~~spl svg=D
{ :x |
	(x * 0.5).pi.sin
}.unitFunctionPlot
~~~

![](Help/Image/unitFunctionPlot-D.svg)

Unit quarter sine ramp,
ascending,
fourth quadrant,
concave curve:

~~~spl svg=E
{ :x |
	(x * 0.5 - 0.5).pi.sin + 1.0
}.unitFunctionPlot
~~~

![](Help/Image/unitFunctionPlot-E.svg)

Unit Bartlett window:

~~~spl svg=F
{ :x |
	(x - 0.5).bartlettWindow
}.unitFunctionPlot
~~~

![](Help/Image/unitFunctionPlot-F.svg)

Unit Hann window,
the sine or cosine window:

~~~spl svg=G
{ :x |
	(x - 0.5).hannWindow
}.unitFunctionPlot
~~~

![](Help/Image/unitFunctionPlot-G.svg)

Unit Gaussian window

~~~spl svg=H
{ :x |
	(x - 0.5).gaussianWindow(0.15)
}.unitFunctionPlot
~~~

![](Help/Image/unitFunctionPlot-H.svg)

Unit hyperbolic tangent function:

~~~spl svg=I
{ :x |
	(x * 2.0 - 1.0).pi.tanh * 0.5 + 0.5
}.unitFunctionPlot
~~~

![](Help/Image/unitFunctionPlot-I.svg)

Unit square wave function:

~~~spl svg=J
{ :x |
	x.squareWave * 0.5 + 0.5
}.unitFunctionPlot
~~~

![](Help/Image/unitFunctionPlot-J.svg)

* * *

See also: functionPlot

Guides: Curve Functions, Plotting Functions, Sigmoid Functions, Signal Processing Functions, Window Functions
