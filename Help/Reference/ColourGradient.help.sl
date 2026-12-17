# ColourGradient

- _ColourGradient([c₁ c₂ …], [p₁ p₂ …])_

A `Type` holding a colour gradient.
A colour gradient is a list of colours and a corresponding list of positions in the range _(0,1)_.

The `size` of a colour gradient is the number of colours,
or equally the numer of positions.

Plot the _Pastel_ gradient,
from the _Mathematica_ collection of the `colourGradients` library,
resampled to thirty-two places:

~~~spl svg=A
system
.colourGradients['Mathematica']['Pastel']
.resample(32L)
~~~

![](Help/Image/ColourGradient-A.svg)

The method `namedColourGradient` answers a `ColourGradient` value:

~~~spl svg=B
'Kovesi/Linear-Bmy-10-95-C78'
.namedColourGradient
.resample(24L)
~~~

![](Help/Image/ColourGradient-B.svg)

The unary form requires a matrix.
A yellow-magenta-blue gradient with the magenta positioned at two-thirds:

~~~spl svg=C
ColourGradient(
	[
		1.0 1.0 0.0;
		1.0 0.0 1.0;
		0.0 0.0 1.0
	],
	[
		0.00 0.66 1.00
	]
)
~~~

![](Help/Image/ColourGradient-C.svg)

Linear grayscale gradient from left to right:

~~~spl svg=D
ColourGradient(
	[
		0.0 0.0 0.0;
		1.0 1.0 1.0
	],
	[
		0.0 1.0
	]
)
~~~

![](Help/Image/ColourGradient-D.svg)

Linear gradient of two colours, red and yellow:

~~~spl svg=E
ColourGradient(
	[
		1.0 0.0 0.0;
		1.0 1.0 0.0
	],
	[
		0.0 1.0
	]
)
~~~

![](Help/Image/ColourGradient-E.svg)

Linear gradient of four colours,
red, blue, green and yellow:

~~~spl svg=F
ColourGradient(
	[
		1.000 0.000 0.000;
		0.163 0.373 0.600;
		0.000 0.660 0.200;
		1.000 1.000 0.000
	],
	[
		0.000 0.333 0.666 1.000
	]
)
~~~

![](Help/Image/ColourGradient-F.svg)

* * *

See also: Colour, ColourPalette, colourGradients, continuousColourGradient, discreteColourGradient, namedColourGradient, resample

Guides: Colour Functions

References:
_Mathematica_
[1](https://reference.wolfram.com/language/ref/LinearGradientImage.html),
_W_
[1](https://en.wikipedia.org/wiki/Color_gradient)
