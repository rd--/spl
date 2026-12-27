# hannWindow

- _hannWindow(x)_

Answer the Hann window function at the number _x_,
also known as the raised cosine window.

Evaluate symbolically:

```
>> `x`.hannWindow
(if
  (> (abs x) 0.5)
  0
  (+
    (- 0.5 (* 0.5 (cos (* (* 2 π) x))))
    (cos (* (* 2 π) x))
  )
)
```

At specific values:

```
>>> 0.1.hannWindow(0.5)
0.904508
```

Threads over lists, zero at each end-point:

```
>>> [-1 -0.5 0 0.5 1].hannWindow
[0 0 1 0 0]
```

Hann window function:

~~~spl svg=A
(-0.5 -- 0.5).functionPlot(
	hannWindow/1
)
~~~

![](Help/Image/hannWindow-A.svg)

Discrete Hann window of length 15:

~~~spl svg=B
(-0.5 -- 0.5).discretize(
	15,
	hannWindow/1
).discretePlot
~~~

![](Help/Image/hannWindow-B.svg)

Frequency response of the Hann window:

~~~spl svg=C
51.windowTable { :x |
	x.hannWindow
}.fftPlot(512, 'Centered', 'Logarithmic')
~~~

![](Help/Image/hannWindow-C.svg)

* * *

See also: hammingTable, hammingWindow

Guides: Window Functions

References:
_Mathematica_
[1](https://mathworld.wolfram.com/HanningFunction.html)
[2](https://reference.wolfram.com/language/ref/HannWindow.html),
_Python_
[1](https://docs.scipy.org/doc/scipy/reference/generated/scipy.signal.windows.hann.html),
_W_
[1](https://en.wikipedia.org/wiki/Hann_function)
