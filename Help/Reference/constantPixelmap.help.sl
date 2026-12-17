# constantPixelmap

- _constantPixelmap(c, [w h])_

Answer a `Pixelmap` image of the specified size with constant pixel values of _c_.

At `Float`,
answer a constant gray image:

~~~spl png=A
0.6.constantPixelmap([75 120])
~~~

![](Help/Image/constantPixelmap-A.png)

At `List`,
answer a constant _(r,g,b)_ colour image:

~~~spl png=B
[0.875 0.25 0.125]
.constantPixelmap([75 120])
~~~

![](Help/Image/constantPixelmap-B.png)

At `RgbColour`,
answer a constant colour image:

~~~spl png=C
RgbColour([0.25 0.5 0.75], 0)
.constantPixelmap([75 120])
~~~

![](Help/Image/constantPixelmap-C.png)

* * *

See also: Pixelmap

Guides: Image Functions

References:
_Mathematica_
[1](https://reference.wolfram.com/language/ref/ConstantImage.html)
