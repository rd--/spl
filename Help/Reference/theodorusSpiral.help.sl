# theodorusSpiral

- _theodorusSpiral(n)_

Answer the first _n_ coordinates of the Theodorus spiral.

Plot spiral,
with connecting radii:

~~~spl svg=A
let c = 17.theodorusSpiral;
let r = c.collect { :each |
	Line([[0 0], each])
};
[c.Line, r]
~~~

![](Help/Image/theodorusSpiral-A.svg)

The first few terms,
point set:

~~~spl svg=B
150.theodorusSpiral
.PointSet
~~~

![](Help/Image/theodorusSpiral-B.svg)

The first few terms at equal radii,
the angles exhibit the equidistribution property:

~~~spl svg=C
150.theodorusSpiral
.collect(normalize/1)
.PointSet
~~~

![](Help/Image/theodorusSpiral-C.svg)

_Note:_
There is an implementation of the continuous extension by P.J. Davis however it is very slow to calculate.

* * *

See also: archimedeanSpiral, doyleSpiral, eulerSpiral, logarithmicSpiral, norwichSpiral, sqrt, tractrixSpiral

Guides: Geometry Functions

References:
_Mathematica_
[1](https://mathworld.wolfram.com/TheodorusSpiral.html),
_W_
[1](https://en.wikipedia.org/wiki/Spiral_of_Theodorus)

Further Reading: Davis 1993
