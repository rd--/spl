# bartlettWindow

- _bartlettWindow(x)_

Answer the Bartlett window function at _x_.
The Bartlett window is also called the triangular window or Fejér window.

Evaluate symbolically:

```
>> `x`.bartlettWindow
(if
  (> (abs x) 0.5)
  0
  (if
    (> x 0)
    (- 1 (* 2 x))
    (+ 1 (* 2 x))
  )
)
```

At `Float`:

```
>>> 0.1.bartlettWindow
0.8
```

Threads over lists, zero at each end-point:

```
>>> [-1 -0.5 0 0.5 1].bartlettWindow
[0 0 1 0 0]
```

The Bartlett window function:

~~~spl svg=A
(-0.5 -- 0.5).functionPlot(
	bartlettWindow/1
)
~~~

![](Help/Image/bartlettWindow-A.svg)

Discrete Bartlett window of length 15:

~~~spl svg=B
(-0.5 -- 0.5).discretize(
	15,
	bartlettWindow/1
).discretePlot
~~~

![](Help/Image/bartlettWindow-B.svg)

Frequency response of the Bartlett window:

~~~spl svg=C
51.windowTable(
	bartlettWindow/1
).fftPlot(512, 'Centered', 'Logarithmic')
~~~

![](Help/Image/bartlettWindow-C.svg)

* * *

See also: bartlettHannWindow, blackmanWindow, welchWindow

Guides: Window Functions

References:
_Mathematica_
[1](https://mathworld.wolfram.com/BartlettFunction.html)
[2](https://reference.wolfram.com/language/ref/BartlettWindow.html),
_Mathworks_
[1](https://mathworks.com/help/signal/ref/bartlett.html)
[2](https://mathworks.com/help/signal/ref/triang.html)
