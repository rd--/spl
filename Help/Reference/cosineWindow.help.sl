# cosineWindow

- _cosineWindow(x, α=1)_

Answer the cosine window function at _x_ given the parameter α.

Evaluate symbolically:

```
>> `x`.cosineWindow(`α`)
(if
  (> (abs x) 0.5)
  0
  (^ (cos (* x π)) α)
)
```

Evaluate numerically:

```
>>> 0.1.cosineWindow(1.0)
0.9511
```

Threads over lists, zero at each end-point:

```
>>> [-1.0 -0.5 0.0 0.5 1.0].cosineWindow(1.0)
[0.0 0.0 1.0 0.0 0.0]
```

Cosine window function:

~~~spl svg=A
(-1.0 -- 1.0).functionPlot(cosineWindow/1)
~~~

![](Help/Image/cosineWindow-A.svg)

Shape of a cosine window using a specified parameter:

~~~spl svg=B
(-1.0 -- 1.0).functionPlot { :x |
	x.cosineWindow(3.0)
}
~~~

![](Help/Image/cosineWindow-B.svg)

Discrete cosine window of length 15:

~~~spl svg=C
(-0.5 -- 0.5).discretize(
	15,
	cosineWindow/1
).discretePlot
~~~

![](Help/Image/cosineWindow-C.svg)

Frequency response of the cosine window:

~~~spl svg=D
51.windowTable(
	cosineWindow/1
).fftPlot(512, 'Centered', 'Logarithmic')
~~~

![](Help/Image/cosineWindow-D.svg)

* * *

See also: gaussianWindow, hammingWindow, hannWindow, kaiserWindow, welchWindow

Guides: Window Functions

References:
_Mathematica_
[1](https://reference.wolfram.com/language/ref/CosineWindow.html)
