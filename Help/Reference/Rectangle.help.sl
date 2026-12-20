# Rectangle

- _Rectangle([x₁ y₁ …], [x₂ y₂ …])_

A `Type` that represents an axis-aligned rectangle,
from the lower left coordinate _(x₁,y₁,…)_
to the upper right coordinate _(x₂,y₂,…)_.

```
>>> let r = Rectangle([0 0], [1 1]);
>>> (
>>> 	r.isRectangle,
>>> 	r.center,
>>> 	r.width,
>>> 	r.height
>>> )
(true, [0.5 0.5], 1, 1)
```

Quadrants:

```
>>> let r = Rectangle([0 0], [1 1]);
>>> (
>>> 	r.lowerLeftQuadrant.center,
>>> 	r.upperRightQuadrant.center
>>> )
(
	[1/4 1/4],
	[3/4 3/4]
)
```

Calculate the `circumcircle` and `incircle`, the latter only existing for squares:

```
>>> let r = Rectangle([-1 -1], [1 1]);
>>> (r.circumcircle, r.incircle)
(
	Circle([0 0], 2 * 2.sqrt),
	Circle([0 0], 1)
)
```

The unary form maps over appropriately shaped arrays.
Calculate the `centroid`:

```
>>> Rectangle[0 1; 3 3]
>>> .centroid
[3/2 2]
```

Two squares,
threads over lists:

~~~spl svg=A
Rectangle[
	0 0;
	1 1
	:;
	0.5 0.5;
	1.5 1.5
]
~~~

![](Help/Image/Rectangle-A.svg)

Two golden rectangles, one rotated:

~~~spl svg=B
let r = Rectangle[0 0; 1.goldenRatio 1];
[
	r,
	r.Polygon.rotate(1/3.pi)
]
~~~

![](Help/Image/Rectangle-B.svg)

A sequence of nine randomly displaced squares,
each rotated,
binary constructor:

~~~spl svg=C
let rng = Sfc32(314920);
1:9.collect { :x |
	let y = rng.next * 4;
	Rectangle(
		[x, y],
		[x + 1, y + 1]
	).Polygon.rotate(rng.next.pi)
}
~~~

![](Help/Image/Rectangle-C.svg)

Golden rectangle sub-divisions:

~~~spl svg=D
let phi = 1.goldenRatio;
let f = { :n |
	(n = 0).if {
		[0, 0, 1, -1]
	} {
		let [a, b, c, d] = f(n - 1);
		let x = phi ^ n.-;
		(n % 4).caseOf([
			0 -> { [a, d, a + x, d - x] },
			1 -> { [c, d + x, c + x, d] },
			2 -> { [c - x, b + x, c, b] },
			3 -> { [a - x, b, a, b - x] }
		])
	}
};
0:7.collect { :k |
	let [a, b, c, d] = f(k);
	Rectangle([a -b], [c -d])
}
~~~

![](Help/Image/Rectangle-D.svg)

Plot scaled quadrants:

~~~spl svg=E
let r = Rectangle[-2 -1; 2 1];
[
	r.lowerLeftQuadrant,
	r.lowerRightQuadrant,
	r.upperLeftQuadrant,
	r.upperRightQuadrant
].collect { :each |
	each.scale([0.95 0.9])
}
~~~

![](Help/Image/Rectangle-E.svg)

The archetypal Pythagorean triangle,
as the enclosure of three squares:

~~~spl svg=F
[
	Rectangle[0 -3; 3 0],
	Rectangle[3 0; 7 4],
	Rectangle[0 0; 5 5].rotate(
		1/2.pi - (4 / 5).arcCos,
		[0 0]
	)
]
~~~

![](Help/Image/Rectangle-F.svg)

Print string:

```
>>> Rectangle([0.0, 0.0], [1.0, 1.0])
>>> .printString
'Rectangle([0.0, 0.0], [1.0, 1.0])'
```

* * *

See also: Circle, Line, LineDrawing, Point, Polygon, Triangle, centeredRectangle, unitSquare, vertexCoordinates

Guides: Geometry Functions

References:
_Mathematica_
[1](https://mathworld.wolfram.com/Rectangle.html)
[2](https://mathworld.wolfram.com/Square.html)
[3](https://reference.wolfram.com/language/ref/Rectangle.html),
_W_
[1](https://en.wikipedia.org/wiki/Rectangle)
