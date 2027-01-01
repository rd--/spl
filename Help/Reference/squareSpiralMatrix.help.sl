# squareSpiralMatrix

- _squareSpiralMatrix(n, k='Clockwise')_

Answer an _n×n_ matrix of the first _n²_ integers arranged in a clockwise or counter-clockwise spiral,
starting at the centre and first descending.

Clockwise square spiral matrix:

```
>>> 5.squareSpiralMatrix(
>>> 	'Clockwise'
>>> )
[
	17 18 19 20 21;
	16  5  6  7 22;
	15  4  1  8 23;
	14  3  2  9 24;
	13 12 11 10 25
]
```

Counter-clockwise square spiral matrix:

```
>>> 5.squareSpiralMatrix(
>>> 	'Counterclockwise'
>>> )
[
	21 20 19 18 17;
	22  7  6  5 16;
	23  8  1  4 15;
	24  9  2  3 14;
	25 10 11 12 13
]
```

Clockwise square spiral matrix,
matrix plot:

~~~spl svg=A
11.squareSpiralMatrix('Clockwise')
.matrixPlot
~~~

![](Help/Image/squareSpiralMatrix-A.svg)

Counter-clockwise square spiral matrix,
matrix plot:

~~~spl svg=B
11.squareSpiralMatrix('Counterclockwise')
.matrixPlot
~~~

![](Help/Image/squareSpiralMatrix-B.svg)

Small clockwise Ulam spiral:

~~~spl svg=C
25.squareSpiralMatrix('Clockwise')
.isPrime.boole.matrixPlot
~~~

![](Help/Image/squareSpiralMatrix-C.svg)

Small counter-clockwise Ulam spiral:

~~~spl svg=D
25.squareSpiralMatrix('Counterclockwise')
.isPrime.boole.matrixPlot
~~~

![](Help/Image/squareSpiralMatrix-D.svg)

* * *

See also: evoluteSpiralMatrix, spiralMatrix, squareSpiral

Guides: Matrix Functions
