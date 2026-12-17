# randomBitmap

- _randomBitmap(r, p=0.5, [w, h])_

Answer a random `Bitmap` of width _w_ columns and height _h_ rows,
where the probablity that a bit is set is _p_.

A sparse random bitmap:

~~~spl png=A
Sfc32(6783214)
.randomBitmap(0.15, [100 100])
~~~

![](Help/Image/randomBitmap-A.png)

A dense random bitmap:

~~~spl png=B
Sfc32(6783214)
.randomBitmap(0.85, [100 100])
~~~

![](Help/Image/randomBitmap-B.png)

* * *

See also: Bitmap, randomBit, randomGreymap, randomPixelmap

Guides: Image Functions
