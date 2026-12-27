# welchWindow

- _welchWindow(x, alpha=1)_

Answer the Welch window function at _x_ given the parameter α.

Evaluate symbolically:

```
>> `x`.welchWindow(`α`)
(if
  (> (abs x) 0.5)
  0
  (/ (- (* α α) (* 4 (* x x))) (* α α))
)
```

Evaluate numerically:

```
>>> 0.1.welchWindow(1)
0.96
```

Threads over lists, zero at each end-point:

```
>>> [-1 -0.5 0 0.5 1].welchWindow(1)
[0 0 1 0 0]
```

The Welch window function:

~~~spl svg=A
(-1.0 -- 1.0).functionPlot(welchWindow/1)
~~~

![](Help/Image/welchWindow-A.svg)

Shape of a _Welch_ window using a specified parameter:

~~~spl svg=B
(-1.0 -- 1.0).functionPlot { :x |
	x.welchWindow(1.2)
}
~~~

![](Help/Image/welchWindow-B.svg)

Discrete Welch window of length 15:

~~~spl svg=C
(-0.5 -- 0.5).discretize(
	15,
	welchWindow/1
).discretePlot
~~~

![](Help/Image/welchWindow-C.svg)

Frequency response of the Welch window:

~~~spl svg=D
51.windowTable { :x |
	x.welchWindow
}.fftPlot(512, 'Centered', 'Logarithmic')
~~~

![](Help/Image/welchWindow-D.svg)

* * *

See also: gaussianWindow, hammingWindow, kaiserWindow, welchTable

Guides: Window Functions

References:
_Mathematica_
[1](https://mathworld.wolfram.com/WelchApodizationFunction.html)
[2](https://reference.wolfram.com/language/ref/WelchWindow.html)
