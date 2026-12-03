# Drawing for Gyrostasis

_Drawing for ‘Gyrostasis’_ (1968) is a preparatory drawing by Robert Smithson.
One construction for this drawing is:

~~~spl svg=A
nestList(
	midpointPolygon/1,
	regularPolygon(6, [0, 0], 1, 1/6.pi),
	11
)
~~~

![](Help/Image/Drawing%20for%20Gyrostasis-A.svg)

In this construction we begin with a regular polygon,
centered at _(0,0)_,
with a radius of _1_ and initial angle of _π/6_,
and iteratively construct the sequence of eleven mid-point polygons.

The approximate pitches of a set of Gamelan instruments from Yogyakarta,
the instruments are, in sequence,
_Kempul_ (Slendro=1),
_Gender Barung_ (Slendro=1+5+5+3=14),
_Bonang Barung_ (Slendro=4+5+1=10, Pelog=7+7=14),
_Saron Demung_ (Slendro=1+5=6),
_Saron Barung_ (Slendro=5),
_Saron Panerus_ (Slendro=5+1=6):

~~~spl svg=B
Url(
	'json/Suhirdjan.json',
	'https://rohandrape.net/uc/sp-id/'
).fetchJson.then { :a |
	let b = a.column(5);
	let c = (60 - 36).midiCps;
	(b / c).kurenniemiNotation
}
~~~

![](Help/Image/Drawing%20for%20Gyrostasis-B.svg)

The drawing is scaled so that it occupied the same _vertical space_ as the gamut of the instrument tones,
and the points at which the lines of the _Gyrostasis_ drawing intersecte with the pitches of the instruments are calculated:

~~~spl svg=C
Url(
	'json/Gyrostasis.json',
	'https://rohandrape.net/uc/sp-id/'
).fetchJson.then { :x |
	TemporalData(x)
	.scatterPlot
}
~~~

![](Help/Image/Drawing%20for%20Gyrostasis-C.svg)

Smithson marks a sequence of eleven triangles in the drawing.
We can reconstruct this sequence as:

~~~spl svg=D
nestList(
	midpointPolygon/1,
	regularPolygon(6, [0, 0], 1, 1/6.pi),
	10
).withCollect([4, 3 .. -6]) { :x :i |
	midpointTriangles(x).atMod(i)
}
~~~

![](Help/Image/Drawing%20for%20Gyrostasis-D.svg)

There is an earlier, untitled, drawing from 1963 that invokes this same _vortex_ of hexagons,
in particular the derived midpoint triangles:

> At the centre of another of Smithson’s collages the artist
> positions a detail from one of the most enigmatic and aesthetically
> sensual paintings in the history of Western art:
> Julienne-Hippolyte-Joséphine d’Estrées pinching the nipple of her
> sister, Gabrielle d’Estrées. Smithson places the mysterious and
> contentious subject in a dizzying abyss of twelve hexagonal frames,
> composed of numerous repeated triangles. Painted in shades of
> yellow, red, blue and white, the frames once again draw the viewer’s
> eye to the curious detail of the Mannerist work, which is attributed
> to the School of Fontainebleau. (Hantke 2023, p.8)

~~~spl svg=E
let c = [
	250 198 209;
	254 152 113;
	250 207 133;
	108 216 192;
	228 153 160;
	85 131 155
] / 255.0;
nestList(
	midpointPolygon/1,
	regularPolygon(6, [0, 0], 1, -1/15.pi),
	10
).withIndexCollect { :x :i |
	let y = midpointTriangles(x);
	let z = GeometryCollection(y);
	i.isOdd.if {
		AnnotatedGeometry(
			z,
			(fillColour: RgbColour(c[i + 1 // 2]))
		)
	} {
		z
	}
}
~~~

![](Help/Image/Drawing%20for%20Gyrostasis-E.svg)

* * *

Further Reading: Hantke 2023, Tsai 1991
