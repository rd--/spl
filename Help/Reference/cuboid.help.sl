# cuboid

- _cuboid(p⌊, p⌈)_

Answer a `Polyhedron` of an axis-aligned cuboid with lower corner _p⌊_ and upper corner _p⌈_.

A unit cuboid:

~~~spl svg=A
cuboid([0 0 0], [1 1 1])
~~~

![](Help/Image/cuboid-A.svg)

Cuboids with different sizes:

~~~spl svg=B
[
	0 0 0; 1 3 1:;
	2 1 1; 4 2 3
].cuboid
~~~

![](Help/Image/cuboid-B.svg)

The same geometry with indicated projection:

~~~spl svg=C
[
	0 0 0; 1 3 1:;
	2 1 1; 4 2 3
].cuboid
.PerspectiveDrawing(
	(
		projection: AxonometricProjection[
			1.0 -1/6.pi;
			1.0 1/4.pi;
			1.0 1/2.pi
		],
		height: 100.0
	)
)
~~~

![](Help/Image/cuboid-C.svg)

Random cuboid collection,
binary constructor form:

~~~spl svg=D
let rng = Sfc32(397371);
{
	let p = rng.randomReal([0 7], [3]);
	cuboid(p, p + 1)
} ! 13
~~~

![](Help/Image/cuboid-D.svg)

* * *

See also: Polyhedron, unitCube

Guides: Geometry Functions

References:
_Mathematica_
[1](https://reference.wolfram.com/language/ref/Cuboid.html),
_W_
[1](https://en.wikipedia.org/wiki/Cuboid)
