# integerDigits

- _integerDigits(n, b=10, k=auto)_

Answer a `List` of the decimal digits in the integer _n_ in base _b_ to _k_ places.

Find digits in base 10:

```
>>> 58127L.integerDigits
[5 8 1 2 7]

>>> [5 8 1 2 7].fromDigits
58127L

>>> 58127L.integerLength
5
```

The sign is ignored:

```
>>> -3141L.integerDigits
[3 1 4 1]

>>> -3141L.integerDigits(10L, 4L)
[3 1 4 1]

>>> -3.141D.integerDigits
[3 1 4 1]
```

Find digits in base 2 & 3:

```
>>> 58127.integerDigits(2)
[1 1 1 0 0 0 1 1 0 0 0 0 1 1 1 1]

>>> 58127.integerDigits(3)
[2 2 2 1 2 0 1 2 1 2]
```

Binary digit sequence, padded with zeros:

```
>>> 56.integerDigits(2, 8)
[0 0 1 1 1 0 0 0]

>>> [0 0 1 1 1 0 0 0]
>>> .fromDigits(2)
56
```

Bases larger than ten can be used:

```
>>> 58127.integerDigits(16L)
[14 3 0 15]

>>> 1234135634L.integerDigits(16L)
[4 9 8 15 6 10 5 2]

>>> 1234135634L.integerDigits(36L)
[20 14 27 29 5 14]
```

Bases larger than thirty-six can be used:

```
>>> 1234135634L.integerDigits(60L)
[1 35 13 35 27 14]

>>> 58127L.integerDigits(123L)
[3 103 71]
```

Threads over lists:

```
>>> [0 7 23].integerDigits
[0; 7; 2 3]

>>> [6 7 2 0 13].integerDigits(2)
[1 1 0; 1 1 1; 1 0; 0; 1 1 0 1]
```

At `Integer`:

```
>>> let i = 5752090994058710841670361653731519L;
>>> let d = i.integerDigits(10L);
>>> (d, i = d.fromDigits(10L))
(
	[
		5 7 5 2 0 9 0 9 9 4
		0 5 8 7 1 0 8 4 1 6
		7 0 3 6 1 6 5 3 7 3
		1 5 1 9
	],
	true
)
```

Find the digits of 7 in different bases:

```
>>> 7L.integerDigits(2L:4L)
[1 1 1; 2 1; 1 3]
```

Write the number ten in bases from two to eleven:

```
>>> 10.integerDigits(2:11)
[
	1 0 1 0;
	1 0 1;
	2 2;
	2 0;
	1 4;
	1 3;
	1 2;
	1 1;
	1 0;
	10
]
```

Unary expansion,
OEIS [A000042](https://oeis.org/A000042):

```
>>> 1:9.collect { :n | n.integerDigits(1) }
[
	1;
	1 1;
	1 1 1;
	1 1 1 1;
	1 1 1 1 1;
	1 1 1 1 1 1;
	1 1 1 1 1 1 1;
	1 1 1 1 1 1 1 1;
	1 1 1 1 1 1 1 1 1
]
```

Find only the last 4 digits:

```
>>> 6345354.integerDigits(10, 4)
[5 3 5 4]
```

Count from zero to seven in binary, answers to three places:

```
>>> 0:7.integerDigits(2, 3)
[
	0 0 0;
	0 0 1;
	0 1 0;
	0 1 1;
	1 0 0;
	1 0 1;
	1 1 0;
	1 1 1
]

>>> 2 ^ 3
8
```

Number of ones in the ternary expansion of _n_,
OEIS [A062756](https://oeis.org/A062756):

```
>>> 0:23.collect { :i |
>>> 	i.integerDigits(3)
>>> 	.count(isOne/1)
>>> }
[
	0 1 0 1 2 1 0 1 0 1
	2 1 2 3 2 1 2 1 0 1
	0 1 2 1
]
```

Find the the _population count_,
the number of ones in the binary representation of a non-negative integer,
for the first few powers of three:

```
>>> 0:29.collect { :i |
>>> 	(3 ^ i).integerDigits(2)
>>> 	.count(isOne/1)
>>> }
[
	01 02 02 04 03 06 06 05 06 08
	09 13 10 11 14 15 11 14 14 17
	17 20 19 22 16 18 24 30 25 25
]
```

Least numbers whose square and cube, taken together, are pandigital _n_ times,
c.f. OEIS [A364024](https://oeis.org/A364024):

```
>>> let n = 69 ^ [2 3];
>>> (n, n.integerDigits.++.sort!)
([4761 328509], [0 1 2 3 4 5 6 7 8 9])

>>> let n = 6534L ^ [2L 3L];
>>> (n, n.integerDigits.++.sort!)
(
	[42693156 278957081304],
	[0 0 1 1 2 2 3 3 4 4 5 5 6 6 7 7 8 8 9 9]
)

>>> let n = 497375L ^ [2L 3L];
>>> (n, n.integerDigits.++.sort!)
(
	[
		247381890625L,
		123041567849609375L
	],
	[
		0 0 0 1 1 1 2 2 2 3
		3 3 4 4 4 5 5 5 6 6
		6 7 7 7 8 8 8 9 9 9
	]
)

>>> 46839081L ^ [2L 3L]
[
	2193899508924561L,
	102760236804377735568441L
]

>>> 4641856941L ^ [2L 3L]
[
	21546835860709877481L,
	100017329596623853972439445621L
]
```

`integerDigits` discards the sign:

```
>>> -22.integerDigits
[2 2]
```

Create a Champernowne word, c.f. OEIS [A007376](https://oeis.org/A007376):

```
>>> 0:29.collect(integerDigits/1).++
[
	0 1 2 3 4 5 6 7 8 9
	1 0 1 1 1 2 1 3 1 4
	1 5 1 6 1 7 1 8 1 9
	2 0 2 1 2 2 2 3 2 4
	2 5 2 6 2 7 2 8 2 9
]
```

It is an error if the operand is not an integer:

```
>>> {
>>> 	-3.141.integerDigits
>>> }.hasError
true
```

First few non-trivial palindromic prime numbers:

```
>>> 99.primesList.select { :x |
>>> 	let d = x.integerDigits;
>>> 	d.size > 1 & { d = d.reverse }
>>> }
[11 101 131 151 181 191 313 353 373 383]
```

Calculate the Thue-Morse sequence,
OEIS [A010060](https://oeis.org/A010060):

```
>>> 0:35.collect { :n |
>>> 	integerDigits(n, 2).count { :x |
>>> 		x = 1
>>> 	}.isOdd.boole
>>> }
[
	0 1 1 0 1 0 0 1 1 0
	0 1 0 1 1 0 1 0 0 1
	0 1 1 0 0 1 1 0 1 0
	0 1 1 0 0 1
]
```

At `Decimal`,
answer the list of significant digits without indicating the location of the decimal place,
see also `realDigits`:

```
>>> 3.141D.integerDigits
[3 1 4 1]

>>> 0.010D.integerDigits
[0 1 0]
```

Numbers with exactly three ones in binary expansion,
OEIS [A014311](https://oeis.org/A014311):

```
>>> 1:99.select { :n |
>>> 	integerDigits(n, 2)
>>> 	.countOccurences(1) = 3
>>> }
[
	 7 11 13 14 19 21 22 25 26 28
	35 37 38 41 42 44 49 50 52 56
	67 69 70 73 74 76 81 82 84 88
	97 98
]
```

OEIS [A029931](https://oeis.org/A029931):

```
>>> 0:77.collect { :n |
>>> 	let b = n.integerDigits(2);
>>> 	b.dot([b.size .. 1; -1])
>>> }
[
	 0  1  2  3  3  4  5  6  4  5
	 6  7  7  8  9 10  5  6  7  8
	 8  9 10 11  9 10 11 12 12 13
	14 15  6  7  8  9  9 10 11 12
	10 11 12 13 13 14 15 16 11 12
	13 14 14 15 16 17 15 16 17 18
	18 19 20 21  7  8  9 10 10 11
	12 13 11 12 13 14 14 15
]
```

Compositions,
OEIS [A101211](https://oeis.org/A101211),
and [A227736](https://oeis.org/A227736) for reverse:

```
>>> 1:34.collect { :n |
>>> 	n.integerDigits(2)
>>> 	.split(=)
>>> 	.collect(size/1)
>>> }
[
	1;
	1 1;
	2;
	1 2;
	1 1 1;
	2 1;
	3;
	1 3;
	1 2 1;
	1 1 1 1;
	1 1 2;
	2 2;
	2 1 1;
	3 1;
	4;
	1 4;
	1 3 1;
	1 2 1 1;
	1 2 2;
	1 1 1 2;
	1 1 1 1 1;
	1 1 2 1;
	1 1 3;
	2 3;
	2 2 1;
	2 1 1 1;
	2 1 2;
	3 2;
	3 1 1;
	4 1;
	5;
	1 5;
	1 4 1;
	1 3 1 1
]
```

Compositions in reverse lexicographic order,
OEIS [A066099](https://oeis.org/A066099):

```
>>> 0:40.collect { :n |
>>> 	let a = n.integerDigits(2);
>>> 	let b = a.reverse;
>>> 	let c = b.indicesOf(1);
>>> 	let d = [0] ++ c;
>>> 	let e = d.differences;
>>> 	e.reverse
>>> }
[
	;
	1;
	2;
	1 1;
	3;
	2 1;
	1 2;
	1 1 1;
	4;
	3 1;
	2 2;
	2 1 1;
	1 3;
	1 2 1;
	1 1 2;
	1 1 1 1;
	5;
	4 1;
	3 2;
	3 1 1;
	2 3;
	2 2 1;
	2 1 2;
	2 1 1 1;
	1 4;
	1 3 1;
	1 2 2;
	1 2 1 1;
	1 1 3;
	1 1 2 1;
	1 1 1 2;
	1 1 1 1 1;
	6;
	5 1;
	4 2;
	4 1 1;
	3 3;
	3 2 1;
	3 1 2;
	3 1 1 1;
	2 4
]
```

Subsets of integers arranged in Yates order,
OEIS [A048793](https://oeis.org/A048793):

```
>>> 0:30.collect { :n |
>>> 	n.integerDigits(2)
>>> 	.reverse
>>> 	.indicesOf(1)
>>> }
[
	;
	1;
	2;
	1 2;
	3;
	1 3;
	2 3;
	1 2 3;
	4;
	1 4;
	2 4;
	1 2 4;
	3 4;
	1 3 4;
	2 3 4;
	1 2 3 4;
	5;
	1 5;
	2 5;
	1 2 5;
	3 5;
	1 3 5;
	2 3 5;
	1 2 3 5;
	4 5;
	1 4 5;
	2 4 5;
	1 2 4 5;
	3 4 5;
	1 3 4 5;
	2 3 4 5
]
```

Concatenate the decimal numbers _n,n-1,…,1_,
OEIS [A000422](https://oeis.org/A000422):

```
>>> 1:10.collect { :n |
>>> 	Range(n, 1, -1)
>>> 	.collect(integerDigits/1)
>>> 	.catenate
>>> 	.fromDigits
>>> }
[
	1
	21
	321
	4321
	54321
	654321
	7654321
	87654321
	987654321
	10987654321
]
```

List of binary words that correspond to a valid pairing of parentheses,
OEIS [A036991](https://oeis.org/A036991):

```
>>> 1:100.select { :n |
>>> 	n.integerDigits(2)
>>> 	.reverse
>>> 	.replaceAllWith!(0, -1)
>>> 	.accumulate
>>> 	.min > -1
>>> }
[
	 1  3  5  7 11 13 15 19 21 23
	27 29 31 39 43 45 47 51 53 55
	59 61 63 71 75 77 79 83 85 87
	91 93 95
]
```

Bit reversal,
OEIS [A030101](https://oeis.org/A030101):

```
>>> 0:23.collect { :n |
>>> 	n.integerDigits(2)
>>> 	.reverse
>>> 	.fromDigits(2)
>>> }
[
	 0  1  1  3  1  5  3  7  1  9
	 5 13  3 11  7 15 1  17  9 25
	 5 21 13 29
]
```

Final digit of _n_,
OEIS [A010879](https://oeis.org/A010879):

```
>>> 0:39.collect { :n |
>>> 	n.integerDigits.last
>>> }
[
	0 1 2 3 4 5 6 7 8 9 0 1 2 3 4 5 6 7 8 9
	0 1 2 3 4 5 6 7 8 9 0 1 2 3 4 5 6 7 8 9
]
```

Numbers _k_ such that _2^k_ contains no zeroes in base three,
OEIS [A102483](https://oeis.org/A102483):

```
>>> (2 ^ [0 1 2 3 4 15]).integerDigits(3)
[1; 2; 1 1; 2 2; 1 2 1; 1 1 2 2 2 2 1 1 2 2]
```

One-based position of the first zero from the least significant digit in the ternary expansion of _2^n_, or zero,
OEIS [A117970](https://oeis.org/A117970):

```
>>> 0:21.collect { :n |
>>> 	let d = (2 ^ n).integerDigits(3);
>>> 	d.reverse.indexOf(0)
>>> }
[0 0 0 0 0 3 2 2 4 4 5 4 2 2 4 0 3 4 2 2 3 3]
```

One-based position of the first two from the least significant digit in the ternary expansion of _2^n_, or zero,
OEIS [A117971](https://oeis.org/A117971):

```
>>> 0:21.collect { :n |
>>> 	let d = (2 ^ n).integerDigits(3);
>>> 	d.reverse.indexOf(2)
>>> }
[0 1 0 1 2 1 4 1 0 1 2 1 3 1 3 1 2 1 5 1 8 1]
```

The non-octal numbers,
numbers containing an eight or nine,
OEIS [A057104](https://oeis.org/A057104):

```
>>> 1:70.select { :n |
>>> 	n.integerDigits.max > 7
>>> }
[8 9 18 19 28 29 38 39 48 49 58 59 68 69]
```

Primes _p_ such that the _p_ minus the sum of the digits of _p_ minus the product of the digits of _p_ is square,
OEIS [A399489](https://oeis.org/A399489):

```
>>> 1:100.prime.select { :n |
>>> 	let t = n.integerDigits;
>>> 	(n - (t.sum - t.product)).isPerfectSquare
>>> }
[17 29 47 89 97 179 349 383 419 449]
```

_n_-th prime minus its binary reversal,
OEIS [A265326](https://oeis.org/A265326):

~~~spl svg=A oeis=A265326
let k = 200;
1:k.collect { :n |
	let m = n.prime;
	let r = m.integerDigits(2).reverse;
	m - r.fromDigits(2)
}.scatterPlot
~~~

![](Help/Image/integerDigits-A.svg)

Balanced ternary enumeration of integers,
OEIS [A117966](https://oeis.org/A117966):

~~~spl svg=B oeis=A117966
let k = 123;
0:k.collect { :i |
	i.integerDigits(3).collect { :n |
		(n = 2).if { -1 } { n }
	}.fromDigits(3)
}.scatterPlot
~~~

![](Help/Image/integerDigits-B.svg)

Bit patterns for _n_-bit integers:

~~~spl svg=C
let n = 6;
let m = 2 ^ (n - 1) - 1;
0:m.collect { :i |
	i.integerDigits(2, n)
}.matrixPlot
~~~

![](Help/Image/integerDigits-C.svg)

The least not occurring integer such that partial sum,
written in binary,
contains binary _n_ as a substring,
OEIS [A160855](https://oeis.org/A160855):

~~~spl svg=D oeis=A160855
let m = 250;
let a = [];
let k = 1;
1.toDo(m) { :n |
	let k = 1;
	{
		a.includes(k) | {
			let p = a.sum + k;
			let q = p.integerDigits(2);
			let r = n.integerDigits(2);
			let s = q.sequencePosition(r);
			s = []
		}
	}.whileTrue {
		k := k + 1
	};
	a.add!(k)
};
a.scatterPlot
~~~

![](Help/Image/integerDigits-D.svg)

_n_ minus the product of the nonzero digits of _n_,
OEIS [A063543](https://oeis.org/A063543):

~~~spl svg=E oeis=A063543
1:250.collect { :n |
	let d = n.integerDigits;
	n - d.reject(isZero/1).product
}.scatterPlot
~~~

![](Help/Image/integerDigits-E.svg)

Scatter plot of the first half of the integer digits of the decimal representation of _1/503_:

~~~spl svg=F
Decimal(1/503, 251)
.integerDigits
.scatterPlot
~~~

![](Help/Image/integerDigits-F.svg)

Number of runs in binary expansion of _n_,
OEIS [A005811](https://oeis.org/A005811):

~~~spl svg=G oeis=A005811
1:255.collect { :n |
	n.integerDigits(2)
	.split(=)
	.collect(size/1)
	.size
}.scatterPlot
~~~

![](Help/Image/integerDigits-G.svg)

Product of run lengths in binary representation,
OEIS [A167489](https://oeis.org/A167489):

~~~spl svg=H oeis=A167489
0:250.collect { :n |
	n.integerDigits(2)
	.split(=)
	.collect(size/1)
	.product
}.scatterPlot
~~~

![](Help/Image/integerDigits-H.svg)

Count the number of occurrences of the _n_-th digit of the sequence among the first _n_ digits,
OEIS [A322182](https://oeis.org/A322182):

~~~spl svg=I oeis=A322182
let a = [1];
let d = [1];
2.toDo(200) { :i |
	let p = d[i - 1];
	let q = (1 .. i - 1).sum { :j |
		(d[j] = p).boole
	};
	a.add!(q);
	d.addAll!(q.integerDigits)
};
a.scatterPlot
~~~

![](Help/Image/integerDigits-I.svg)

Product of decimal digits of _n_,
OEIS [A007954](https://oeis.org/A007954):

~~~spl svg=J oeis=A007954
1:150.collect { :n |
	n.integerDigits.product
}.scatterPlot
~~~

![](Help/Image/integerDigits-J.svg)

Making numbers into palindromic numbers,
OEIS [A033865](https://oeis.org/A033865):

~~~spl svg=K oeis=A033865
0:87.collect { :n |
	{ :i |
		let j = i.integerDigits;
		i + j.reverse.fromDigits
	}.nestWhile(n) { :i |
		let j = i.integerDigits;
		j.isPalindrome.not
	}
}.scatterPlot.log
~~~

![](Help/Image/integerDigits-K.svg)

Primes where every suffix is prime,
OEIS [A033664](https://oeis.org/A033664):

~~~spl svg=L oeis=A033664
1:200.prime.select { :n |
	n.integerDigits
	.allButFirst
	.suffixes
	.collect(fromDigits/1)
	.allSatisfy(isPrime/1)
}.scatterPlot
~~~

![](Help/Image/integerDigits-L.svg)

Numbers that cubed have only even digits,
OEIS [A052004](https://oeis.org/A052004):

~~~spl svg=M oeis=A052004
0:5000.select { :n |
	(n ^ 3).integerDigits
	.allSatisfy(isEven/1)
}.stepPlot
~~~

![](Help/Image/integerDigits-M.svg)

Numbers written in the dyadic system,
OEIS [A007931](https://oeis.org/A007931):

~~~spl svg=N oeis=A007931
1:94.collect { :n |
	let a = (n + 1).integerDigits(2);
	(a + 1).allButFirst.fromDigits
}.scatterPlot.logScale
~~~

![](Help/Image/integerDigits-N.svg)

Expected time until the _n_-th possible sequence of coin tosses,
OEIS [A059943](https://oeis.org/A059943):

~~~spl svg=O oeis=A059943
1:126.collect { :n |
	let a = (n + 1).integerDigits(2);
	let b = a.drop(1) + 1;
	let c = [];
	1.toDo(b.size) { :k |
		let d = b.first(k) = b.last(k);
		c.addFirst!(d.boole)
	};
	2 * c.fromDigits(2)
}.stepPlot
~~~

![](Help/Image/integerDigits-O.svg)

Triangle of values of _n_ written in base _k_ with digits reversed,
OEIS [A191780](https://oeis.org/A191780):

~~~spl svg=P oeis=A191780
2:13.triangularArray { :n :k |
	n.integerDigits(k)
	.reverse
	.fromDigits(k)
}.catenate.scatterPlot
~~~

![](Help/Image/integerDigits-P.svg)

Least _k>1_ with _k=Σ(d(k^n))_,
OEIS [A046017](https://oeis.org/A046017):

~~~spl svg=Q oeis=A046017
1L:47L.collect { :n |
	let k = 2L;
	{
		k = (k ^ n).integerDigits.sum
	}.whileFalse {
		k := k + 1L
	};
	k
}.stepPlot
~~~

![](Help/Image/integerDigits-Q.svg)

Integers on the positive x-axis of clockwise spiral on a square lattice,
OEIS [A033953](https://oeis.org/A033953):

~~~spl svg=R oeis=A033953
let k = 105;
let m = (k ^ 2) + (10 * k);
let a = 0:m.collect(
	integerDigits/1
).catenate;
0:k.collect { :n |
	(n = 0).if {
		0
	} {
		a[
			(4 * (n ^ 2))
			+
			(3 * n) + 1
		]
	}
}.discretePlot
~~~

![](Help/Image/integerDigits-R.svg)

Enumeration of partitions by binary representation,
OEIS [A125106](https://oeis.org/A125106):

~~~spl svg=S oeis=A125106
1:43.collect { :n |
	let d = n.integerDigits(2);
	let x = d.reverse.indicesOf(1);
	let m = x.size;
	(x - 1:m + 1).reverse
}.catenate.stepPlot
~~~

![](Help/Image/integerDigits-S.svg)

Write _n_ in base three and reverse order of digits,
OEIS [A030341](https://oeis.org/A030341):

~~~spl svg=T oeis=A030341
0:40.collect { :n |
	n.integerDigits(3).reverse
}.catenate.discretePlot
~~~

![](Help/Image/integerDigits-T.svg)

Sum of squares of digits of _n_,
OEIS [A003132](https://oeis.org/A003132):

~~~spl svg=U oeis=A003132
0:200.collect { :n |
	n.integerDigits.square.sum
}.scatterPlot
~~~

![](Help/Image/integerDigits-U.svg)

The Sum of the digits of _n_ minus the product of the digits of _n_,
OEIS [A062329](https://oeis.org/A062329):

~~~spl svg=V oeis=A062329
0:115.collect { :n |
	let t = n.integerDigits;
	t.sum - t.product
}.discretePlot
~~~

![](Help/Image/integerDigits-V.svg)

Largest number that is _n_ times the sum of its decimal digits,
OEIS [A052489](https://oeis.org/A052489):

~~~spl svg=W oeis=A052489
0:85.collect { :n |
	let m = 1;
	{
		9 * m * n > (10 ^ m)
	}.whileTrue {
		m := m + 1
	};
	let k = 9 * m * n;
	{
		k.integerDigits.sum * n != k
	}.whileTrue {
		k := k - 1
	};
	k
}.discretePlot
~~~

![](Help/Image/integerDigits-W.svg)

* * *

See also: digitCount, fromDigits, hammingWeight, integerLength

Guides: Bitwise Functions, Integer Functions, Integer Sequence Functions, Mathematical Functions

References:
_Mathematica_
[1](https://mathworld.wolfram.com/Digit.html)
[2](https://reference.wolfram.com/language/ref/IntegerDigits.html),
_OEIS_
[1](https://oeis.org/A062756)
[2](https://oeis.org/A364024)
[3](https://oeis.org/A007376)
[4](https://oeis.org/A265326)
[5](https://oeis.org/A117966)
[6](https://oeis.org/A160855)
[7](https://oeis.org/A010060)
[8](https://oeis.org/A063543)
[9](https://oeis.org/A005811)
[10](https://oeis.org/A014311)
[11](https://oeis.org/A029931)
[12](https://oeis.org/A066099)
[13](https://oeis.org/A048793)
[14](https://oeis.org/A167489)
[15](https://oeis.org/A101211)
[16](https://oeis.org/A322182)
[17](https://oeis.org/A007954)
[18](https://oeis.org/A000422)
[19](https://oeis.org/A036991)
[20](https://oeis.org/A030101)
[21](https://oeis.org/A033664)
[22](https://oeis.org/A191780),
_W_
[1](https://en.wikipedia.org/wiki/Numerical_digit)

Further Reading: Blum 1986

Categories: Converting
