# delannoyNumber

- _delannoyNumber(m, n)_

The Delannoy number _D_ counts the paths from the southwest corner _(0, 0)_ of a rectangular grid to the northeast corner _(m, n)_, using only single steps north, northeast, or east.

First few terms,
OEIS [A008288](https://oeis.org/A008288):

```
>>> { :m :n |
>>> 	m.delannoyNumber(n)
>>> }.table(0L:9L, 0L:6L)
[
	1  1   1    1    1     1     1;
	1  3   5    7    9    11    13;
	1  5  13   25   41    61    85;
	1  7  25   63  129   231   377;
	1  9  41  129  321   681  1289;
	1 11  61  231  681  1683  3653;
	1 13  85  377 1289  3653  8989;
	1 15 113  575 2241  7183 19825;
	1 17 145  833 3649 13073 40081;
	1 19 181 1159 5641 22363 75517
]
```

The central Delannoy numbers,
OEIS [A001850](https://oeis.org/A001850):

```
>>> 0:8.collect { :n |
>>> 	delannoyNumber(n, n)
>>> }
[1 3 13 63 321 1683 8989 48639 265729]

>>> 0:8.collect { :n |
>>> 	hypergeometric2F1(
>>> 		-n, n + 1, 1, -1
>>> 	)
>>> }
[1 3 13 63 321 1683 8989 48639 265729]
```

Sum read by antidiagonals are the Pell numbers,
OEIS [A000129](https://oeis.org/A000129):

```
>>> 0:8.antidiagonalArray(
>>> 	delannoyNumber/2
>>> ).collect(sum/1)
[1 2 5 12 29 70 169 408 985]

>>> 10.pellSequence
[0 1 2 5 12 29 70 169 408 985]
```

Matrix plot of square array of Delannoy numbers modulo three:

~~~spl png=A
{ :m :n |
	(m.delannoyNumber(n) % 3L) / 2L
}.table(0L:80L, 0L:80L).Greymap
~~~

![](Help/Image/delannoyNumber-A.png)

Square array of Delannoy numbers read by antidiagonals,
OEIS [A008288](https://oeis.org/A008288):

~~~spl svg=B oeis=A008288
0L:17L.antidiagonalArray(
	delannoyNumber/2
).catenate.scatterPlot.log
~~~

![](Help/Image/delannoyNumber-B.svg)

* * *

See also: binomial, catalanNumber, delannoySequence, dyckWords, narayanaSequence

References:
_Mathematica_
[1](https://mathworld.wolfram.com/DelannoyNumber.html),
_OEIS_
[1](https://oeis.org/A008288)
[2](https://oeis.org/A001850),
_W_
[1](https://en.wikipedia.org/wiki/Delannoy_number)
