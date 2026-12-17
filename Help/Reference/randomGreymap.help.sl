# randomGreymap

- _randomGreymap(r, d, [w, h])_

Answer a random `Greymap` of width _w_ columns and height _h_ rows,
drawn from the probability distribution _d_.
Out of range values from _d_ are clamped to _(0,1)_.

A uniform random greymap:

~~~spl png=A
let d = UniformDistribution(0.0, 1.0);
Sfc32(6783214).randomGreymap(d, [100 100])
~~~

![](Help/Image/randomGreymap-A.png)

A normal random greymap:

~~~spl png=B
let d = NormalDistribution(0.5, 0.2);
let r = Sfc32(789214);
r.randomGreymap(d, [100 100])
~~~

![](Help/Image/randomGreymap-B.png)

* * *

See also: Greymap, randomBitmap, randomPixelmap, randomReal

Guides: Image Functions
