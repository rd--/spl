# Greymap

- _Greymap(m)_

Answer a `Greymap` of the matrix _m_.
A `Greymap` is a discrete image where each cell is a real number between `zero` and `one`.

`Greymap` in portable graymap format:

```
>> [
>> 	1.0 0.0 0.0;
>> 	0.0 0.5 0.0;
>> 	0.0 0.0 1.0
>> ].Greymap
>> .encodePgm(2)
P2
3 3
2
2 0 0
0 1 0
0 0 2
```

Plot a table of values of five sine waves in random directions:

~~~spl png=A
let r = Sfc32(31684);
let n = r.randomReal([0 10], [5 2]);
let k = 99;
let i = (0.0 -- 5.0).subdivide(k);
(
	1 - { :x :y |
		n.sum { :each |
			each.dot([x, y]).sin
		} / 5
	}.table(i, i).abs
).Greymap
~~~

![](Help/Image/Greymap-A.png)

Plot the `sin` function at integer points:

~~~spl png=B
let i = -50:50;
{ :x :y |
	(x * y * 3E-3).sin * 0.5 + 0.5
}.table(i, i)
.Greymap
~~~

![](Help/Image/Greymap-B.png)

Draw Julia set:

~~~spl png=C
let julia = { :c |
	{ :y :x |
		let z = x.J(y);
		let n = 0;
		{ z.absSquare < 4 }.whileTrue {
			z := z ^ 2 + c;
			n := n + 1
		};
		n
	}.table(
		(-1.0 -- 1.0).discretize(100),
		(-1.5 -- 1.5).discretize(150)
	)
};
let m = julia(-0.786J0.147);
m
.rescale([m.deepMin, m.deepMax], [1, 0])
.Greymap
~~~

![](Help/Image/Greymap-C.png)

Draw trigonometric function, rescaling:

~~~spl png=D
let x = (-4.0 -- 4.0).discretize(200);
{ :i :j |
	i + ((i ^ 2) + (j ^ 2)).sin
}.table(x, x).rescale.Greymap
~~~

![](Help/Image/Greymap-D.png)

Aliasing patterns from sampling the `sin` function at large integer values (Kaplan 2005):

~~~spl png=E
let i = (0.0 -- 143.0).discretize(200);
{ :x :y |
	(x.square + y.square).sin
}.table(i, i).rescale.Greymap
~~~

![](Help/Image/Greymap-E.png)

`Greymap` of `rescale` of the matrix _m_,
a gradient,
rescaled from _(1,10000)_ to _(0,1)_:

~~~spl png=F
[100 100].iota.rescale.Greymap
~~~

![](Help/Image/Greymap-F.png)

* * *

See also: Bitmap, Image, Svg, matrixPlot

Guides: Image Functions

References:
_W_
[1](https://en.wikipedia.org/wiki/Grayscale)
[2](https://en.wikipedia.org/wiki/Netpbm)
