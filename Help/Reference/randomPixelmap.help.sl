# randomPixelmap

- _randomPixelmap(r, d, [w, h])_

Answer a random `Pixelmap` of width _w_ columns and height _h_ rows,
drawn from the probability distribution _d_.
Out of range values from _d_ are clamped to _(0,1)_.

A uniform random pixel map:

~~~spl png=A
let d = UniformDistribution(0.0, 1.0);
Sfc32(6783214).randomPixelmap(d, [100 100])
~~~

![](Help/Image/randomPixelmap-A.png)

A normal random pixel map:

~~~spl png=B
let d = NormalDistribution(0.5, 0.2);
let r = Sfc32(789214);
r.randomPixelmap(d, [100 100])
~~~

![](Help/Image/randomPixelmap-B.png)

A Laplacian random pixel map:

~~~spl png=C
let d = LaplaceDistribution(0.0, 0.2);
let r = Sfc32(802131);
r.randomPixelmap(d, [100 100])
~~~

![](Help/Image/randomPixelmap-C.png)

A Cauchy random pixel map:

~~~spl png=D
let d = CauchyDistribution(0.0, 0.2);
let r = Sfc32(802131);
r.randomPixelmap(d, [100 100])
~~~

![](Help/Image/randomPixelmap-D.png)

* * *

See also: Pixelmap, randomBitmap, randomGreymap, randomReal

Guides: Image Functions
