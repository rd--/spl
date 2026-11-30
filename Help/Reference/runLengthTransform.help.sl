# runLengthTransform

- _runLengthTransform(n, f/1)_

Answer the run-length transform of the integer sequence given by the unary function _f_.

Run length transform of _S(n)=Fibonacci(n+1)_,
OEIS [A246028](https://oeis.org/A246028):

```
>>> 63L.runLengthTransform { :n |
>>> 	(n + 1L).fibonacci
>>> }
[
	1 1 1 2 1 1 2 3 1 1 1 2 2 2 3 5 1 1 1 2
	1 1 2 3 2 2 2 4 3 3 5 8 1 1 1 2 1 1 2 3
	1 1 1 2 2 2 3 5 2 2 2 4 2 2 4 6 3 3 3 6
	5 5 8
]
```

Run length transform of _S(n)=Fibonacci(n+1)_,
OEIS [A246028](https://oeis.org/A246028):

~~~spl svg=A oeis=A246028
200L.runLengthTransform { :n |
	(n + 1L).fibonacci
}.scatterPlot
~~~

![](Help/Image/runLengthTransform-A.svg)

Run length transform of `primorial`,
OEIS [A278159](https://oeis.org/A278159):

```
>>> 15L.runLengthTransform(primorial/1)
[
	1  2  2  6  2  4  6 30  2  4
	4 12  6 12 30
]
```

Run length transform of `primorial`,
log scale scatter plot,
OEIS [A278159](https://oeis.org/A278159):

~~~spl svg=B oeis=A278159
100L.runLengthTransform(primorial/1)
.scatterPlot.log
~~~

![](Help/Image/runLengthTransform-B.svg)

* * *

See also: runLengthsOf

Guides: Integer Sequence Functions

References:
_OEIS_
[1](https://oeis.org/A246028)
[2](https://oeis.org/A278159)
