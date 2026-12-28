# Writing

- _Writing(s, [x, y], a='Center')_

`Writing` is a `Type` holding a `String` _s_,
with associated coordinates _c_,
and alignment rule _a_.

Writing can be part of a line drawing:

~~~spl svg=A
let o = [0.0 0.0];
let c = Circle(o, [25.0 50.0 75.0]);
let p = Point(o);
let w = Writing('Zero', o, 'Center');
[c, p, w]
~~~

![](Help/Image/Writing-A.svg)

Letters randomly placed at lattice points in a circle:

~~~spl svg=B
let r = Sfc32(6793);
let c = Circle([0.0, 0.0], 100.0);
let p = Point([0.0, 0.0]);
let l = 'greek'.namedAlphabet;
let w = l.collect { :each |
	Writing(
		each,
		r.randomSmallInteger([-70.0 70.0], [2L]),
		'Center'
	)
};
[c, p, w]
~~~

![](Help/Image/Writing-B.svg)

A clock face:

~~~spl svg=C
let c = Circle([0 0], 100);
let p = 12.circlePoints([0 0], 115, 0.5.pi);
let w = 1:12.collect { :i |
	Writing(
		i.integerString,
		p.atWrap(13 - i),
		'Center'
	)
};
[c, w]
~~~

![](Help/Image/Writing-C.svg)

Text aligned at lower-left,
center,
and lower right:

~~~spl svg=D
[
	Rectangle([0 0], [100, 100]),
	Writing('Rectangle', [0 100], 'LowerLeft'),
	Writing('Square', [50 50], 'Center'),
	Writing('Polygon', [100 0], 'LowerRight')
]
~~~

![](Help/Image/Writing-D.svg)

* * *

See also: Record, Rectangle, String, boundingBox

Guides: Drawing Functions, Geometry Functions
