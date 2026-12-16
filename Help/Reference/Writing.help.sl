# Writing

- _Writing(s, c)_

`Writing` is a `Type` holding a `String` _s_ with associated coordinates _c_.

Writing can be part of a line drawing:

~~~spl svg=A
let c = Circle([0 0], 100);
let w = Writing('Writing', [0, 0]);
let r = w.boundingBox.Rectangle;
[c, w, r]
~~~

![](Help/Image/Writing-A.svg)

Letters randomly placed in a circle:

~~~spl svg=B
let r = Sfc32(6793);
let c = Circle([0 0], 100);
let l = 'greek'.namedAlphabet;
let w = l.collect { :each |
	Writing(
		each,
		r.randomSmallInteger([-70.0 70.0], [2L])
	)
};
[c, w]
~~~

![](Help/Image/Writing-B.svg)

* * *

See also: Record, String
