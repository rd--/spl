# diamondSpiral

- _diamondSpiral(n)_

Answer the first _n_ lattice coordinates of a counterclockwise diamond spiral.

_x_-coordinates of diamond spiral,
OEIS [A010751](https://oeis.org/A010751):

~~~spl svg=A oeis=A010751
65L.diamondSpiral
.column(1)
.scatterPlot
~~~

![](Help/Image/diamondSpiral-A.svg)

_y_-coordinates of diamond spiral,
OEIS [A305258](https://oeis.org/A305258):

~~~spl svg=B oeis=A305258
65L.diamondSpiral
.column(2)
.scatterPlot
~~~

![](Help/Image/diamondSpiral-B.svg)

Diamond spiral:

~~~spl svg=C
65L.diamondSpiral
.pointLinePlot
~~~

![](Help/Image/diamondSpiral-C.svg)

Diamond spiral matrix:

```
>>> let a = 32L.diamondSpiral;
>>> let b = a.deepMin.abs + 1;
>>> (a + b).withIndexCollect(->)
>>> .SparseArray
>>> .normalArray
[
	 0  0  0 22  0  0  0;
	 0  0 23 11 21  0  0;
	 0 24 12  4 10 20  0;
	25 13  5  1  3  9 19;
	26 14  6  2  8 18 32;
	 0 27 15  7 17 31  0;
	 0  0 28 16 30  0  0;
	 0  0  0 29  0  0  0
]
```

Diamond spiral matrix,
matrix plot:

~~~spl svg=D
let a = 98L.diamondSpiral;
let b = a.deepMin.abs + 1;
(a + b).withIndexCollect(->)
.SparseArray
.matrixPlot
~~~

![](Help/Image/diamondSpiral-D.svg)

* * *

See also: squareSpiral

Guides: Geometry Functions
