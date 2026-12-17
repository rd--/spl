# Pixelmap

- _Pixelmap(a)_

Answer a `Pixelmap` of the _m×n×3_ array _a_.
A pixel map is a discrete image where each cell is an _(r,g,b)_ triple of real numbers,
between `zero` and `one`.

Show a `Pixelmap` in portable pixel map,
or _.ppm_,
format:

```
>> [
>> 	1.0 0.0 0.0;
>> 	0.0 1.0 0.0
>> 	:;
>> 	0.0 0.0 1.0;
>> 	0.0 1.0 1.0
>> ].Pixelmap
>> .encodePpm(1)
P3
2 2
1
1 0 0 0 1 0
0 0 1 0 1 1
```

Create a `Pixelmap` from a constant array:

~~~spl png=A
[100 162].constantArray(
	[0.25 0.5 0.75]
).Pixelmap
~~~

![](Help/Image/Pixelmap-A.png)

* * *

See also: Bitmap, Greymap, Svg, arrayPlot, constantPixelmap

Guides: Image Functions

References:
_Mathematica_
[1](https://reference.wolfram.com/language/ref/Image.html),
_W_
[1](https://en.wikipedia.org/wiki/Pixel)
[2](https://en.wikipedia.org/wiki/Netpbm)
