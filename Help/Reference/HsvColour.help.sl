# HsvColour

- _HsvColour([h s v], alpha=1)_

Answer an `RgbColour` value given `hue`, `saturation` and `value`, all in _(0,1)_.
`HsvColour` is a cylindrical-coordinate representations of points in an `RgbColour` colour model.
The `value` field is also called `brightness`.

Value of `zero` is black:

```
>>> HsvColour[
>>> 	(0.0 -- 1.0).randomElement,
>>> 	(0.0 -- 1.0).randomElement,
>>> 	0.0
>>> ].isBlack
true
```

Saturation of `zero` is grey:

```
>>> HsvColour[
>>> 	(0.0 -- 1.0).randomElement,
>>> 	0.0,
>>> 	(0.0 -- 1.0).randomElement
>>> ].isGrey
true
```

Saturation of `zero` and value of `one` is white:

```
>>> HsvColour[
>>> 	(0.0 -- 1.0).randomElement,
>>> 	0.0,
>>> 	1.0
>>> ].isWhite
true
```

Colour predicates (_s=1_ & _v=1_):

```
>>> HsvColour[0/360 1/1 1/1]
>>> .isRed
true

>>> HsvColour[120/360 1/1 1/1]
>>> .isGreen
true

>>> HsvColour[240/360 1/1 1/1]
>>> .isBlue
true

>>> HsvColour[60/360 1/1 1/1]
>>> .isYellow
true

>>> HsvColour[180/360 1/1 1/1]
>>> .isCyan
true

>>> HsvColour[300/360 1/1 1/1]
>>> .isMagenta
true
```

At specific values:

```
>>> HsvColour[251.5 / 360, 0.887, 0.918]
RgbColour[0.25980, 0.10374, 0.918]
```

A pale green colour swatch:

~~~spl svg=A
HsvColour[1/3 1/4 1/1]
~~~

![](Help/Image/HsvColour-A.svg)

The hue value is cyclic with period `one`:

~~~spl svg=B
ColourGrid(
	Range(0/1, 2/1, 1/8).collect { :h |
		HsvColour[h 1/1 1/1]
	}.enclose
)
~~~

![](Help/Image/HsvColour-B.svg)

Saturation determines how vivid the color is:

~~~spl svg=C
ColourGrid(
	Range(0/1, 1/1, 1/7).collect { :s |
		HsvColour[1/4 s 1/1]
	}.enclose
)
~~~

![](Help/Image/HsvColour-C.svg)

Brightness determines the brightness of the color:

~~~spl svg=D
ColourGrid(
	Range(0/1, 1/1, 1/7).collect { :v |
		HsvColour[1/4 1/1 v]
	}.enclose
)
~~~

![](Help/Image/HsvColour-D.svg)

A smooth diagonal rainbow:

~~~spl svg=E
let n = 13;
{ :y :x |
	HsvColour[
		((x + y) % n) / n,
		0.60,
		0.92
	]
}.table(1:n, 1:n)
.ColourGrid
~~~

![](Help/Image/HsvColour-E.svg)

* * *

See also: Colour, RgbColour, hsv, hsvToRgb

Guides: Colour Functions

References:
_Mathematica_
[1](https://reference.wolfram.com/language/ref/Hue.html),
_W_
[1](https://en.wikipedia.org/wiki/HSL_and_HSV)

Further Reading: Joblove 1978, Smith 1978
