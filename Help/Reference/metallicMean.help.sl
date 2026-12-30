# metallicMean

- _metallicMean(n)_

The metallic mean,
also called the metallic ratio or noble mean,
of an integer _n_ is the number with the continued fraction _[n;n,n,n,n…]_.

Symbolic evaluation:

```
>> `n`.metallicMean
(/ (+ n (sqrt (+ (* n n) 4))) 2)
```

The first five metallic means,
OEIS [A001622](https://oeis.org/A001622),
OEIS [A014176](https://oeis.org/A014176),
OEIS [A098316](https://oeis.org/A098316),
OEIS [A098317](https://oeis.org/A098317),
and
OEIS [A098318](https://oeis.org/A098318):

```
>>> 1:5.collect(metallicMean/1)
[
	1.61803
	2.41421
	3.30278
	4.23607
	5.19258
]

>>> (3.0 + sqrt(13.0)) / 2.0
3.30278

>>> 1.0.goldenRatio ^ 3.0
4.23607

>>> 2.0 + sqrt(5.0)
4.23607

>>> (5.0 + sqrt(29.0)) / 2.0
5.19258
```

The first metallic mean is the `goldenRatio`:

```
>>> let n = 1;
>>> (
>>> 	1.0.goldenRatio,
>>> 	(n + (n.square + 4.0).sqrt) / 2.0
>>> )
(1.618, 1.618)
```

The second metallic mean is the `silverRatio`:

```
>>> let n = 2;
>>> (
>>> 	1.0.silverRatio,
>>> 	(n + (n.square + 4.0).sqrt) / 2.0
>>> )
(2.4142, 2.4142)
```

The continued fractions of the first five metallic means:

```
>>> 1:5.collect { :each |
>>> 	each
>>> 	.metallicMean
>>> 	.continuedFraction(9)
>>> }
[
	1 1 1 1 1 1 1 1 1;
	2 2 2 2 2 2 2 2 2;
	3 3 3 3 3 3 3 3 3;
	4 4 4 4 4 4 4 4 4;
	5 5 5 5 5 5 5 5 5
]
```

First few terms:

~~~spl svg=A
1:23.collect(metallicMean/1)
.discretePlot
~~~

![](Help/Image/metallicMean-A.svg)

First differences of first few terms:

~~~spl svg=B
1:23.collect(metallicMean/1)
.differences
.scatterPlot
~~~

![](Help/Image/metallicMean-B.svg)

* * *

See also: continuedFraction, fibonacci, goldenRatio, silverRatio, supergoldenRatio

Guides: Integer Sequence Functions

References:
_Mathematica_
[1](https://mathworld.wolfram.com/SilverRatio.html),
_OEIS_
[1](https://oeis.org/A001622)
[2](https://oeis.org/A014176)
[3](https://oeis.org/A098316)
[4](https://oeis.org/A098317)
[5](https://oeis.org/A098318),
_W_
[1](https://en.wikipedia.org/wiki/Metallic_mean)

Categories: Math, Constant
