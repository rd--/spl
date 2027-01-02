# primeSignature

- _primeSignature(n)_

Answer the prime signature of _n_,
the exponents of the prime factorization sorted into descending order.

```
>>> 16.primeSignature
[4]

>>> [2 ^ 4].product
16

>>> 60.primeSignature
[2 1 1]

>>> [2 ^ 2, 3 ^ 1, 5 ^ 1].product
60
```

Relation to the second column of `factorInteger`:

```
>>> 360.factorInteger
[
	2 3;
	3 2;
	5 1
]

>>> 360.primeSignature
[3 2 1]

>>> 2250.factorInteger
[
	2 1;
	3 2;
	5 3
]

>>> 2250.primeSignature
[3 2 1]
```

The prime signature of `one` is defined here as the empty set _{}_,
it is sometimes defined as _{1}_:

```
>>> 1.primeSignature
[]

>>> [].product
1
```

First instances of prime signatures,
sorted by sum of signature,
OEIS [A036035](https://oeis.org/A036035):

```
>>> [
>>> 	1    2    4    6   8
>>> 	12   30   16   24  36
>>> 	60  210   32   48  72
>>> 	120  180  420 2310
>>> ].collect(primeSignature/1)
[
	;
	1;
	2;
	1 1;
	3;
	2 1;
	1 1 1;
	4;
	3 1;
	2 2;
	2 1 1;
	1 1 1 1;
	5;
	4 1;
	3 2;
	3 1 1;
	2 2 1;
	2 1 1 1;
	1 1 1 1 1
]
```

First instances of prime signatures,
sorted by first instance,
OEIS [A025487](https://oeis.org/A025487):

```
>>> [
>>> 	1 2 4 6 8
>>> 	12 16 24 30 32
>>> 	36 48 60 64 72
>>> 	96 120 128 144 180
>>> 	192 210 216 240 256
>>> 	288 360 384 420 432
>>> 	480 512 576 720 768
>>> 	840 864 900 960 1024
>>> 	1080 1152 1260 1296 1440
>>> 	1536 1680 1728 1800 1920
>>> 	2048 2160 2304 2310
>>> ].collect(primeSignature/1)
[
	;
	1;
	2;
	1 1;
	3;
	2 1;
	4;
	3 1;
	1 1 1;
	5;
	2 2;
	4 1;
	2 1 1;
	6;
	3 2;
	5 1;
	3 1 1;
	7;
	4 2;
	2 2 1;
	6 1;
	1 1 1 1;
	3 3;
	4 1 1;
	8;
	5 2;
	3 2 1;
	7 1;
	2 1 1 1;
	4 3;
	5 1 1;
	9;
	6 2;
	4 2 1;
	8 1;
	3 1 1 1;
	5 3;
	2 2 2;
	6 1 1;
	10;
	3 3 1;
	7 2;
	2 2 1 1;
	4 4;
	5 2 1;
	9 1;
	4 1 1 1;
	6 3;
	3 2 2;
	7 1 1;
	11;
	4 3 1;
	8 2;
	1 1 1 1 1
]
```

Calculate least integer of each prime signature,
the Hardy-Ramanujan integers,
OEIS [A025487](https://oeis.org/A025487):

```
>>> let ls = [];
>>> let ln = [1];
>>> 2:1000.do { :n |
>>> 	let s = n.primeSignature;
>>> 	ls.includes(s).ifFalse {
>>> 		ls.add!(s);
>>> 		ln.add!(n)
>>> 	}
>>> };
>>> ln
[
	  1   2   4   6   8
	 12  16  24  30  32
	 36  48  60  64  72
	 96 120 128 144 180
	192 210 216 240 256
	288 360 384 420 432
	480 512 576 720 768
	840 864 900 960
]
```

Prime signatures of first few integers,
OEIS [A118914](https://oeis.org/A118914),
also,
without initial term,
OEIS [A212171](https://oeis.org/A212171):

```
>>> 1:20.collect(primeSignature/1)
[
	;
	1;
	1;
	2;
	1;
	1 1;
	1;
	3;
	2;
	1 1;
	1;
	2 1;
	1;
	1 1;
	1 1;
	4;
	1;
	2 1;
	1;
	2 1
]
```

Numbers where the count of ones in the binary expansions of the prime signature is odd,
OEIS [A000028](https://oeis.org/A000028):

```
>>> 1:99.select { :n |
>>> 	n.primeSignature
>>> 	.digitCount(2, 1)
>>> 	.sum
>>> 	.isOdd
>>> }
[
	 2  3  4  5  7  9 11 13 16 17
	19 23 24 25 29 30 31 37 40 41
	42 43 47 49 53 54 56 59 60 61
	66 67 70 71 72 73 78 79 81 83
	84 88 89 90 96 97
]
```

Numbers where the count of ones in the binary expansions of the prime signature is even,
OEIS [A000379](https://oeis.org/A000379):

```
>>> 1:99.select { :n |
>>> 	n.primeSignature
>>> 	.digitCount(2, 1)
>>> 	.sum
>>> 	.isEven
>>> }
[
	 1  6  8 10 12 14 15 18 20 21
	22 26 27 28 32 33 34 35 36 38
	39 44 45 46 48 50 51 52 55 57
	58 62 63 64 65 68 69 74 75 76
	77 80 82 85 86 87 91 92 93 94
	95 98 99
]
```

Numbers having in their canonical prime factorization mutually distinct exponents,
OEIS [A130091](https://oeis.org/A130091):

```
>>> 1:99.select { :n |
>>> 	n.primeSignature.isDuplicateFree
>>> }
[
	 1  2  3  4  5  7  8  9 11 12
	13 16 17 18 19 20 23 24 25 27
	28 29 31 32 37 40 41 43 44 45
	47 48 49 50 52 53 54 56 59 61
	63 64 67 68 71 72 73 75 76 79
	80 81 83 88 89 92 96 97 98 99
]
```

Prime signature of _n_,
OEIS [A212171](https://oeis.org/A212171):

~~~spl svg=A oeis=A212171
1:75.collect(primeSignature/1)
.catenate.scatterPlot
~~~

![](Help/Image/primeSignature-A.svg)

The smallest number with the same prime signature as _n_,
OEIS [A046523](https://oeis.org/A046523):

```
>>> 2:31.collect { :n |
>>> 	let s = n.primeSignature;
>>> 	2:n.detect { :x |
>>> 		x.primeSignature = s
>>> 	}
>>> }
[
	 2  2  4  2  6  2  8  4  6  2
	12  2  6  6 16  2 12  2 12  6
	 6  2 24  4  6  8 12  2 30  2
]
```

The smallest number with the same prime signature as _n_,
OEIS [A046523](https://oeis.org/A046523):

~~~spl svg=B oeis=A046523
2:100.collect { :n |
	let s = n.primeSignature;
	2:n.detect { :x |
		x.primeSignature = s
	}
}.scatterPlot
~~~

![](Help/Image/primeSignature-B.svg)

The prime shadow of _n_,
OEIS [A181819](https://oeis.org/A181819):

```
>>> 2:23.collect { :n |
>>> 	n.primeSignature.prime.product
>>> }
[2 2 3 2 4 2 5 3 4 2 6 2 4 4 7 2 6 2 6 4 4 2]
```

The prime shadow of _n_,
OEIS [A181819](https://oeis.org/A181819):

~~~spl svg=C oeis=A181819
2:120.collect { :n |
	n.primeSignature.prime.product
}.scatterPlot
~~~

![](Help/Image/primeSignature-C.svg)

The number of positive integers up to _n_ with the same prime signature as _n_,
OEIS [A064839](https://oeis.org/A064839):

~~~spl svg=D oeis=A064839
2:99.collect { :n |
	let p = n.primeSignature;
	let q = 2:n.collect(primeSignature/1);
	q.occurrencesOf(p)
}.scatterPlot
~~~

![](Help/Image/primeSignature-D.svg)

For each _n_,
the index of the first occurence of the prime signature of _n_,
OEIS [A101296](https://oeis.org/A101296):

~~~spl svg=E oeis=A101296
let ls = [];
let ln = [];
1:250.do { :n |
	let s = n.primeSignature;
	let i = ls.indexOf(s);
	(i = 0).ifTrue {
		ls.add!(s);
		i := ls.size
	};
	ln.add!(i)
};
ln.scatterPlot
~~~

![](Help/Image/primeSignature-E.svg)

Π of _σ+1_ of the prime signature,
OEIS [A049599](https://oeis.org/A049599):

~~~spl svg=F oeis=A049599
1:115.collect { :n |
	n.primeSignature.product { :i |
		0.divisorSigma(i) + 1
	}
}.scatterPlot
~~~

![](Help/Image/primeSignature-F.svg)

Additive function defined by the recursion _a(p^k)=a(k)_ for any prime _p_,
OEIS [A064372](https://oeis.org/A064372):

~~~spl svg=G oeis=A064372
let a = Map { :n |
	(n = 1L).if {
		1L
	} {
		a.atAll(n.primeSignature).sum
	}
};
a[1L .. 105L]
.stepPlot
~~~

![](Help/Image/primeSignature-G.svg)

Product of exponents of prime factorization of _n_,
OEIS [A005361](https://oeis.org/A005361):

~~~spl svg=H oeis=A005361
1:65.collect { :n |
	n.primeSignature.product
}.discretePlot
~~~

![](Help/Image/primeSignature-H.svg)

Highest exponent in the prime factorization of the _n_-th central binomial coefficient,
OEIS [A263922](https://oeis.org/A263922):

~~~spl svg=I oeis=A263922
1L:65L.collect { :n |
	(2L * n).binomial(n)
	.primeSignature
	.max
}.discretePlot
~~~

![](Help/Image/primeSignature-I.svg)

Number of infinitary divisors of _n_,
OEIS [A037445](https://oeis.org/A037445):

~~~spl svg=J oeis=A037445
1:85.collect { :n |
	n.primeSignature.collect { :e |
		2 ^ e.hammingWeight
	}.product
}.stepPlot
~~~

![](Help/Image/primeSignature-J.svg)

Sum of binary digits in the exponents of the prime factorization of _n_,
OEIS [A064547](https://oeis.org/A064547):

~~~spl svg=K oeis=A064547
1:85.collect { :n |
	n.primeSignature.sum { :e |
		e.hammingWeight
	}
}.stepPlot
~~~

![](Help/Image/primeSignature-K.svg)

Ordered prime signature,
this is neither `primeSignature`,
which is sorted,
or `primeExponents`,
which has zero enries,
OEIS [A124010](https://oeis.org/A124010):

~~~spl svg=L oeis=A124010
1:55.collect { :n |
	n.factorInteger.column(2)
}.catenate.stepPlot
~~~

![](Help/Image/primeSignature-L.svg)

A recurrence table indexed by prime shadow,
OEIS [A323014](https://oeis.org/A323014):

~~~spl svg=M oeis=A323014
{ :a :n |
	n.isPrime.if {
		1
	} {
		1 + a[n.primeSignature.prime.product]
	}
}.recurrenceTable([0], 85)
.discretePlot
~~~

![](Help/Image/primeSignature-M.svg)

Number of ordered factorizations of _n_ ten-factorizations,
OEIS [A111220](https://oeis.org/A111220):

~~~spl svg=N oeis=A111220
let tau = { :n :k |
	(n = 1).if {
		1
	} {
		n.primeSignature.product { :e |
			binomial(e + k - 1, k - 1)
		}
	}
};
1:65.collect { :n |
	n.tau(10)
}.discretePlot
~~~

![](Help/Image/primeSignature-N.svg)

Table by antidiagonals of _τ(n,k)_,
the _k_-th Piltz function,
OEIS [A077592](https://oeis.org/A077592):

~~~spl svg=O oeis=A077592
1:21.antidiagonalArray { :n :k |
	(n = 1).if {
		1
	} {
		n.primeSignature.product { :e |
			binomial(e + k - 1, k - 1)
		}
	}
}.catenate.scatterPlot.log
~~~

![](Help/Image/primeSignature-O.svg)

Number of divisors of _n_ whose prime factorizations contain no repeated positive exponents,
OEIS [A181796](https://oeis.org/A181796):

~~~spl svg=P oeis=A181796
1:105.collect { :n |
	n.divisorSum { :d |
		d.primeSignature.isDuplicateFree.boole
	}
}.scatterPlot
~~~

![](Help/Image/primeSignature-P.svg)

Number of odd exponents in the canonical prime factorization of _n_,
OEIS [A162642](https://oeis.org/A162642):

~~~spl svg=Q oeis=A162642
1:85.collect { :n |
	n.primeSignature.count(isOdd/1)
}.stepPlot
~~~

![](Help/Image/primeSignature-Q.svg)

* * *

See also: factorInteger, primeExponents, primeFactors

Guides: Prime Number Functions

References:
_Mathematica_
[1](https://mathworld.wolfram.com/PrimeSignature.html),
_OEIS_
[1](https://oeis.org/A036035)
[2](https://oeis.org/A025487)
[3](https://oeis.org/A118914)
[4](https://oeis.org/A046523)
[5](https://oeis.org/A181819)
[6](https://oeis.org/A064839)
[7](https://oeis.org/A101296),
_W_
[1](https://en.wikipedia.org/wiki/Prime_signature)
