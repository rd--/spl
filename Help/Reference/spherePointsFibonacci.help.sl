# spherePointsFibonacci

- _spherePointsFibonacci(n)_

Answer the positions of _n_ points of the Fibonacci lattice on the surface of a sphere.

Line drawings of two hundred points on the surface of the unit sphere,
in _x,y_ and _x,z_ views.

_x,y_ view:

~~~spl svg=A
200.spherePointsFibonacci.collect { :each |
	let [x, y, z] = each;
	[x, y]
}.scatterPlot
~~~

![](Help/Image/spherePointsFibonacci-A.svg)

_x,z_ view:

~~~spl svg=B
200.spherePointsFibonacci.collect { :each |
	let [x, y, z] = each;
	[x, z]
}.scatterPlot
~~~

![](Help/Image/spherePointsFibonacci-B.svg)

An _isometric_ projection of the same point set:

~~~spl svg=C
200.spherePointsFibonacci.collect(
	AxonometricProjection(
		1/6.pi, 0.0, 1/6.pi,
		1.0, 1.0, 1.0
	).unaryFunction
).scatterPlot
~~~

![](Help/Image/spherePointsFibonacci-C.svg)

* * *

See also: Sphere, cos, sin, spherePoints

Guides: Geometry Functions

Further Reading: González 2010
