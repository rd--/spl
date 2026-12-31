# divisors

- _divisors(n)_

Answers the `List` of integers that are divisors of the integer _n_.
For all positive integers, `divisors` includes `one` and _n_ as the first and last entries.

Divisors of
OEIS [A018253](https://oeis.org/A018253) _n=24_,
OEIS [A018256](https://oeis.org/A018256) _n=36_,
OEIS [A018261](https://oeis.org/A018261) _n=48_,
OEIS [A018266](https://oeis.org/A018266) _n=60_,
OEIS [A018293](https://oeis.org/A018293) _n=120_,
OEIS [A018321](https://oeis.org/A018321) _n=180_,
OEIS [A018350](https://oeis.org/A018350) _n=240_,
OEIS [A018412](https://oeis.org/A018412) _n=360_,
OEIS [A018609](https://oeis.org/A018609) _n=720_,
OEIS [A018676](https://oeis.org/A018676) _n=840_,
OEIS [A178877](https://oeis.org/A178877) _n=1260_,
OEIS [A178878](https://oeis.org/A178878) _n=1680_,
OEIS [A165412](https://oeis.org/A165412) _n=2520_,
OEIS [A178858](https://oeis.org/A178858) _n=5040_:

```
>>> [
>>> 	24 36 48 60 120 180 240 360 720
>>> 	840 1260 1680 2520 5040
>>> ].divisors
[
	1 2 3 4 6
	8 12 24
	;
	1 2 3 4 6
	9 12 18 36
	;
	1 2 3 4 6
	8 12 16 24 48
	;
	1 2 3 4 5
	6 10 12 15 20
	30 60
	;
	1 2 3 4 5
	6 8 10 12 15
	20 24 30 40 60
	120
	;
	1 2 3 4 5
	6 9 10 12 15
	18 20 30 36 45
	60 90 180
	;
	1 2 3 4 5
	6 8 10 12 15
	16 20 24 30 40
	48 60 80 120 240
	;
	1 2 3 4 5
	6 8 9 10 12
	15 18 20 24 30
	36 40 45 60 72
	90 120 180 360
	;
	1 2 3 4 5
	6 8 9 10 12
	15 16 18 20 24
	30 36 40 45 48
	60 72 80 90 120
	144 180 240 360 720
	;
	1 2 3 4 5
	6 7 8 10 12
	14 15 20 21 24
	28 30 35 40 42
	56 60 70 84 105
	120 140 168 210 280
	420 840
	;
	1 2 3 4 5
	6 7 9 10 12
	14 15 18 20 21
	28 30 35 36 42
	45 60 63 70 84
	90 105 126 140 180
	210 252 315 420 630
	1260
	;
	1 2 3 4 5
	6 7 8 10 12
	14 15 16 20 21
	24 28 30 35 40
	42 48 56 60 70
	80 84 105 112 120
	140 168 210 240 280
	336 420 560 840 1680
	;
	1 2 3 4 5
	6 7 8 9 10
	12 14 15 18 20
	21 24 28 30 35
	36 40 42 45 56
	60 63 70 72 84
	90 105 120 126 140
	168 180 210 252 280
	315 360 420 504 630
	840 1260 2520
	;
	1 2 3 4 5
	6 7 8 9 10
	12 14 15 16 18
	20 21 24 28 30
	35 36 40 42 45
	48 56 60 63 70
	72 80 84 90 105
	112 120 126 140 144
	168 180 210 240 252
	280 315 336 360 420
	504 560 630 720 840
	1008 1260 1680 2520 5040
]
```

Divisors of 30:

```
>>> 30L.divisors
[1L 2L 3L 5L 6L 10L 15L 30L]
```

Divisors of 60:

```
>>> 60.divisors
[1 2 3 4 5 6 10 12 15 20 30 60]
```

Written out:

```
>>> [
>>> 	1,
>>> 	2, 2 * 2,
>>> 	3, 3 * 2, 3 * 2 * 2,
>>> 	5, 5 * 2, 5 * 2 * 2,
>>> 	5 * 3, 5 * 3 * 2, 5 * 3 * 2 * 2
>>> ].sort!
60.divisors
```

Divisors of 1729:

```
>>> 1729.divisors
[1 7 13 19 91 133 247 1729]
```

1729 divided by its divisors:

```
>>> 1729 / [1 7 13 19 91 133 247 1729]
[1729 247 133 91 19 13 7 1]
```

Divisors of 5040, seven factorial,
which is the eighth superior highly composite and colossally abundant number,
the nineteenth highly composite number:

```
>>> 5040.divisors
[
	   1    2    3    4    5
	   6    7    8    9   10
	  12   14   15   16   18
	  20   21   24   28   30
	  35   36   40   42   45
	  48   56   60   63   70
	  72   80   84   90  105
	 112  120  126  140  144
	 168  180  210  240  252
	 280  315  336  360  420
	 504  560  630  720  840
	1008 1260 1680 2520 5040
]
```

For integer input, integer divisors are returned:

```
>>> 6.divisors
[1 2 3 6]
```

Divisors threads element-wise over list arguments:

```
>>> [605 871 824].divisors
[
	1 5 11 55 121 605;
	1 13 67 871;
	1 2 4 8 103 206 412 824
]

>>> [12 28 45 53 64].divisors
[
	1 2 3 4 6 12;
	1 2 4 7 14 28;
	1 3 5 9 15 45;
	1 53;
	1 2 4 8 16 32 64
]
```

First few terms,
OEIS [A027750](https://oeis.org/A027750):

```
>>> 1:12.divisors
[
	1;
	1 2;
	1 3;
	1 2 4;
	1 5;
	1 2 3 6;
	1 7;
	1 2 4 8;
	1 3 9;
	1 2 5 10;
	1 11;
	1 2 3 4 6 12
]
```

Divisor sets for all regular (5-smooth) numbers less than one hundred:

```
>>> 1:100.select { :each |
>>> 	each.isSmoothNumber(5)
>>> }.divisors
[
	1;
	1 2;
	1 3;
	1 2 4;
	1 5;
	1 2 3 6;
	1 2 4 8;
	1 3 9;
	1 2 5 10;
	1 2 3 4 6 12;
	1 3 5 15;
	1 2 4 8 16;
	1 2 3 6 9 18;
	1 2 4 5 10 20;
	1 2 3 4 6 8 12 24;
	1 5 25;
	1 3 9 27;
	1 2 3 5 6 10 15 30;
	1 2 4 8 16 32;
	1 2 3 4 6 9 12 18 36;
	1 2 4 5 8 10 20 40;
	1 3 5 9 15 45;
	1 2 3 4 6 8 12 16 24 48;
	1 2 5 10 25 50;
	1 2 3 6 9 18 27 54;
	1 2 3 4 5 6 10 12 15 20 30 60;
	1 2 4 8 16 32 64;
	1 2 3 4 6 8 9 12 18 24 36 72;
	1 3 5 15 25 75;
	1 2 4 5 8 10 16 20 40 80;
	1 3 9 27 81;
	1 2 3 5 6 9 10 15 18 30 45 90;
	1 2 3 4 6 8 12 16 24 32 48 96;
	1 2 4 5 10 20 25 50 100
]
```

Find all perfect numbers less than 500:

```
>>> 1:499.select { :each |
>>> 	each.divisors.sum = (2 * each)
>>> }
[6 28 496]
```

Orderly numbers,
OEIS [A167408](https://oeis.org/A167408):

```
>>> 1:99.select { :n |
>>> 	let d = n.divisors;
>>> 	let t = d.size;
>>> 	let u = [1 .. t];
>>> 	let k = 3;
>>> 	let m = (t + 4).max(d.last - 2);
>>> 	{
>>> 		k <= m & {
>>> 			(d % k).nub.sort! != u
>>> 		}
>>> 	}.whileTrue {
>>> 		k := k + 1
>>> 	};
>>> 	k <= m
>>> }
[
	 1  2  5  7  8  9 11 12 13 17
	19 20 23 27 29 31 37 38 41 43
	47 52 53 57 58 59 61 67 68 71
	72 73 76 79 83 87 89 97
]
```

Product of divisors of _n_,
OEIS [A007955](https://oeis.org/A007955):

```
>>> 1:21.divisors.collect(product/1)
[
	1 2 3 8 5 36 7 64 27 100 11 1728 13
	196 225 1024 17 5832 19 8000 441
]
```

Multiplicatively perfect numbers,
OEIS [A007422](https://oeis.org/A007422):

```
>>> 1:40.select { :n |
>>> 	n.divisors.product = n.square
>>> }
[1 6 8 10 14 15 21 22 26 27 33 34 35 38 39]
```

A logarithmic plot of `divisors` of the diatonic number 8640,
showing the sigmoid shape typical of divisor sets:

~~~spl svg=A
8640.divisors.log2.linePlot
~~~

![](Help/Image/divisors-A.svg)

At higher resolution (ie. the divisor set of a moderately large integer):

~~~spl svg=B
345600.divisors.log2.linePlot
~~~

![](Help/Image/divisors-B.svg)

A logarithmic plot of the intervals between consecutive divisors:

~~~spl svg=C
8640.divisors.log2.differences.linePlot
~~~

![](Help/Image/divisors-C.svg)

Array read by rows in which row _n_ lists the divisors of _n_ that are _≥√n_,
OEIS [A161908](https://oeis.org/A161908):

~~~spl svg=D oeis=A161908
1:100.collect { :n |
	n.divisors.select { :m |
		m >= n.sqrt
	}
}.catenate.scatterPlot
~~~

![](Help/Image/divisors-D.svg)

Sum of the nonprime divisors of _n_,
OEIS [A023890](https://oeis.org/A023890):

~~~spl svg=E oeis=A023890
1:275.collect { :n |
	n.divisors.reject(isPrime/1).sum
}.scatterPlot
~~~

![](Help/Image/divisors-E.svg)

Largest divisor of _n_,
_≤√n_,
OEIS [A033676](https://oeis.org/A033676):

~~~spl svg=F oeis=A033676
1:100.collect { :n |
	let m = n.sqrt;
	n.divisors.select { :x |
		x <= m
	}.last
}.stepPlot
~~~

![](Help/Image/divisors-F.svg)

Number of odd divisors of _n_,
OEIS [A001227](https://oeis.org/A001227):

~~~spl svg=G oeis=A001227
1:105.collect { :n |
	(n.divisors % 2).sum
}.stepPlot
~~~

![](Help/Image/divisors-G.svg)

Number of torus knots with _n_ crossings,
OEIS [A051764](https://oeis.org/A051764):

~~~spl svg=H oeis=A051764
1:75.collect { :n |
	let t = n.integerSquareRoot;
	n.divisors.count { :k |
		k > t & {
			k.gcd(n / k + 1) = 1
		}
	}
}.discretePlot
~~~

![](Help/Image/divisors-H.svg)

Least number that is not a sum of distinct divisors of _n_,
OEIS [A030057](https://oeis.org/A030057):

~~~spl svg=I oeis=A030057
1:100.collect { :n |
	let m = 1.divisorSigma(n) + 1;
	let d = n.divisors;
	let b = d.powerSet.collect(sum/1);
	1:m.detect { :n |
		b.includes(n).not
	}
}.scatterPlot.log
~~~

![](Help/Image/divisors-I.svg)

Number of permutations of _1:n_ with order dividing _k_,
read by antidiagonals,
OEIS [A008307](https://oeis.org/A008307):

~~~spl svg=J oeis=A008307
let t = { :n :k |
	(
		n >= 0 & {
			k >= 0
		}
	).if {
		k.divisors.sum { :d |
			(n.! / (n - d + 1).!)
			*
			t(n - d, k)
		}
	} {
		1
	}
};
1:13.triangularArray { :n :k |
	t(n - k, k)
}.catenate.scatterPlot.log
~~~

![](Help/Image/divisors-J.svg)

Squarefree part of _n^2-1_,
OEIS [A068310](https://oeis.org/A068310):

~~~spl svg=K oeis=A068310
2:65.collect { :n |
	let m = n.square - 1;
	let d = m.divisors;
	m / d.select(isPerfectSquare/1).max
}.stepPlot
~~~

![](Help/Image/divisors-K.svg)

Smallest remainder of _p+q%n_,
where _p*q=n^2-1_,
OEIS [A069817](https://oeis.org/A069817):

~~~spl svg=L oeis=A069817
1:75.collect { :n |
	(n < 5).if {
		n
	} {
		let r = n;
		let k = n ^ 2 - 1;
		let a = 0;
		k.divisors.do { :p |
			let t = (p + (k / p)) % n;
			(t < r & { p > 1 }).ifTrue {
				(p + 1 = n).if {
					a := r
				} {
					r := t
				}
			}
		};
		a
	}
}.discretePlot
~~~

![](Help/Image/divisors-L.svg)

Triangle read by rows listing the divisors of _n_,
OEIS [A027750](https://oeis.org/A027750):

~~~spl svg=M oeis=A027750
1:23.divisors.catenate.discretePlot
~~~

![](Help/Image/divisors-M.svg)

Number of perfect partitions of _n_,
OEIS [A002033](https://oeis.org/A002033):

~~~spl svg=N oeis=A002033
let a = Map { :n |
	(n < 2L).if {
		n
	} {
		let d = n.divisors;
		a.atAll(d.allButLast).sum
	}
};
a[1L .. 200L]
.scatterPlot.log
~~~

![](Help/Image/divisors-N.svg)

Irregular triangle of the proper divisors of _n_,
OEIS [A027751](https://oeis.org/A027751):

~~~spl svg=O oeis=A027751
2:31.collect { :n |
	n.divisors.allButLast
}.catenate.discretePlot
~~~

![](Help/Image/divisors-O.svg)

Sum of divisors scaled by reverse index,
OEIS [A064945](https://oeis.org/A064945):

~~~spl svg=P oeis=A064945
(1 .. 85).collect { :n |
	let d = n.divisors;
	let k = d.size;
	((k .. 1; -1) * d).sum
}.discretePlot
~~~

![](Help/Image/divisors-P.svg)

Number of odd divisors minus number of even divisors,
OEIS [A048272](https://oeis.org/A048272):

~~~spl svg=Q oeis=A048272
1:115.collect { :n |
	n.divisors.sum { :d |
		(-1 ^ d).negate
	}
}.discretePlot
~~~

![](Help/Image/divisors-Q.svg)

The arithmetic function _v±(n,3)_,
OEIS [A290988](https://oeis.org/A290988):

~~~spl svg=R oeis=A290988
let h = 3;
2:85.collect { :n |
	let d = n.divisors;
	let a = (d - 2) / (2 * h);
	((2 * a.floor + 1) * n / d).max
}.scatterPlot
~~~

![](Help/Image/divisors-R.svg)

The arithmetic function _v3(n,3)_,
OEIS [A289435](https://oeis.org/A289435):

~~~spl svg=S oeis=A289435
2:85.collect { :n |
	n * n.divisors.collect { :d |
		let a = d - 1 - gcd(d, 3);
		((a / 3).floor + 1) / d
	}.max
}.scatterPlot
~~~

![](Help/Image/divisors-S.svg)

Sum of the primes that are one more than the divisors of _n_,
OEIS [A085020](https://oeis.org/A085020):

~~~spl svg=T oeis=A085020
1:65.collect { :n |
	(n.divisors + 1).sum { :x |
		x.isPrime.boole * x
	}
}.discretePlot
~~~

![](Help/Image/divisors-T.svg)

Mapping from the ordering by product to the ordering by sum of ordered pairs,
OEIS [A056534](https://oeis.org/A056534):

~~~spl svg=U oeis=A056534
let a = [];
1L:21L.do { :i |
	i.divisors.do { :j |
		let k = i // j + j - 1L;
		a.add!(
			binomial(k, 2L) + j
		)
	}
};
a.discretePlot
~~~

![](Help/Image/divisors-U.svg)

Theta series of D4 lattice,
OEIS [A004011](https://oeis.org/A004011):

~~~spl svg=V oeis=A004011
1:165.collect { :n |
	24 * n.divisors.select(isOdd/1).sum
}.scatterPlot
~~~

![](Help/Image/divisors-V.svg)

* * *

See also: divisorSigma, divisorSum, gcd, remainder

Guides: Integer Functions

References:
_Mathematica_
[1](https://mathworld.wolfram.com/Divisor.html)
[2](http://reference.wolfram.com/language/ref/Divisors.html),
_OEIS_
[1](https://oeis.org/A167408)
[2](https://oeis.org/A161908)
[3](https://oeis.org/A023890),
_Python_
[1](https://docs.sympy.org/latest/modules/ntheory.html#sympy.ntheory.factor_.divisors),
_W_
[1](https://en.wikipedia.org/wiki/Table_of_divisors)

Categories: Arithmetic
