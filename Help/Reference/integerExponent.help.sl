# integerExponent

- _integerExponent(n, b)_

Answers the highest power of _b_ that divides _n_,
sometimes called the greatest dividing exponent.
In the case where _b_ is a prime _p_,
it is also called the _p_-adic valuation of _n_.

The number of trailing zeroes:

```
>>> 1230000.integerExponent(10)
4
```

At `Integer`:

```
>>> (40L ^ 30L).integerExponent(10L)
30L
```

The highest power of two:

```
>>> ((2 ^ 10) + (2 ^ 7))
>>> .integerExponent(2)
7
```

Number of trailing zeroes in factorials,
threads over lists,
OEIS [A027868](https://oeis.org/A027868):

```
>>> [1L .. 40L].!.integerExponent(10L)
[
	0 0 0 0 1 1 1 1 1 2
	2 2 2 2 3 3 3 3 3 4
	4 4 4 4 6 6 6 6 6 7
	7 7 7 7 8 8 8 8 8 9
]
```

Powers of two in successive integers,
known as the ruler sequence or the binary carry sequence,
OEIS [A007814](https://oeis.org/A007814):

```
>>> 1L:40L.integerExponent(2L)
[
	0 1 0 2 0 1 0 3 0 1
	0 2 0 1 0 4 0 1 0 2
	0 1 0 3 0 1 0 2 0 1
	0 5 0 1 0 2 0 1 0 3
]
```

A formula for Hamming weight,
OEIS [A000120](https://oeis.org/A000120):

```
>>> [1L .. 30L].collect { :n |
>>> 	n - n.factorial.integerExponent(2L)
>>> }
[
	1 1 2 1 2 2 3 1 2 2 3 2 3 3 4
	1 2 2 3 2 3 3 4 2 3 3 4 3 4 4
]
```

Moves for the _n_-disk pyramid puzzle,
known as the ruler function,
OEIS [A001511](https://oeis.org/A001511):

```
>>> [3 4 5].collect { :n |
>>> 	let m = (2 ^ n) - 1;
>>> 	1:m.integerExponent(2) + 1
>>> }
[
	1 2 1 3 1 2 1;
	1 2 1 3 1 2 1 4 1 2 1 3 1 2 1;
	1 2 1 3 1 2 1 4 1 2 1 3 1 2 1 5
	1 2 1 3 1 2 1 4 1 2 1 3 1 2 1
]
```

A sequence related to the Josephus problem,
OEIS [A025480](https://oeis.org/A025480):

```
>>> 1:84.collect { :n |
>>> 	let m = n.integerExponent(2);
>>> 	bitShiftRight(n, m + 1)
>>> }
[
	 0  0  1  0  2  1  3  0  4  2
	 5  1  6  3  7  0  8  4  9  2
	10  5 11  1 12  6 13  3 14  7
	15  0 16  8 17  4 18  9 19  2
	20 10 21  5 22 11 23  1 24 12
	25  6 26 13 27  3 28 14 29  7
	30 15 31  0 32 16 33  8 34 17
	35  4 36 18 37  9 38 19 39  2
	40 20 41 10
]
```

Numbers without a superior odd divisor,
OEIS [A116882](https://oeis.org/A116882),
and the complement sequence
[A116883](https://oeis.org/A116883):

```
>>> 1:639.select { :n |
>>> 	let m = n.integerExponent(2);
>>> 	2 ^ (2 * m) >= n
>>> }
[
	  1   2   4   8  12
	 16  24  32  40  48
	 56  64  80  96 112
	128 144 160 176 192
	208 224 240 256 288
	320 352 384 416 448
	480 512 544 576 608
]

>>> 1:83.select { :n |
>>> 	let m = n.integerExponent(2);
>>> 	n >= (4 ^ m)
>>> }
[
	 1  3  5  6  7  9 10 11 13 14
	15 17 18 19 20 21 22 23 25 26
	27 28 29 30 31 33 34 35 36 37
	38 39 41 42 43 44 45 46 47 49
	50 51 52 53 54 55 57 58 59 60
	61 62 63 65 66 67 68 69 70 71
	72 73 74 75 76 77 78 79 81 82
	83
]
```

Exponent of the largest power of two dividing _(2n)!_,
OEIS [A005187](https://oeis.org/A005187),
also,
with terms repeated,
OEIS [A011371](https://oeis.org/A011371):

```
>>> 0L:51L.collect { :n |
>>> 	(2L * n).!.integerExponent(2L)
>>> }
[
	 0  1  3  4  7  8 10 11 15 16
	18 19 22 23 25 26 31 32 34 35
	38 39 41 42 46 47 49 50 53 54
	56 57 63 64 66 67 70 71 73 74
	78 79 81 82 85 86 88 89 94 95
	97 98
]
```

Complement,
OEIS [A055938](https://oeis.org/A055938):

```
>>> 0L:99L.complement(
>>> 	0L:51L.collect { :n |
>>> 		(2L * n).!.integerExponent(2L)
>>> 	}
>>> )
[
	 2  5  6  9 12 13 14 17 20 21
	24 27 28 29 30 33 36 37 40 43
	44 45 48 51 52 55 58 59 60 61
	62 65 68 69 72 75 76 77 80 83
	84 87 90 91 92 93 96 99
]
```

Characteristic function of powers of two,
OEIS [A209229](https://oeis.org/A209229):

```
>>> 0:21.collect { :n |
>>> 	2 ^ n.integerExponent(2) = n
>>> }.boole
[0 1 1 0 1 0 0 0 1 0 0 0 0 0 0 0 1 0 0 0 0 0]

>>> 0:21.collect { :n |
>>> 	n.log2.isIntegerValuedNumber
>>> }.boole
[0 1 1 0 1 0 0 0 1 0 0 0 0 0 0 0 1 0 0 0 0 0]

>>> 0:21.collect { :n |
>>> 	(n > 0) & {
>>> 		n.bitAnd(n - 1) = 0
>>> 	}
>>> }.boole
[0 1 1 0 1 0 0 0 1 0 0 0 0 0 0 0 1 0 0 0 0 0]

>>> (0:22 - 1).bitLength.differences
[0 1 1 0 1 0 0 0 1 0 0 0 0 0 0 0 1 0 0 0 0 0]
```

_2Gde(n,2)+1_,
OEIS [A037227](https://oeis.org/A037227):

```
>>> 1:17.collect { :n |
>>> 	2 * n.integerExponent(2) + 1
>>> }
[1 3 1 5 1 3 1 7 1 3 1 5 1 3 1 9 1]
```

Numbers whose binary representation ends in an even number of zeroes,
OEIS [A003159](https://oeis.org/A003159):

```
>>> 1:23.select { :n |
>>> 	n.integerExponent(2).isEven
>>> }
[1 3 4 5 7 9 11 12 13 15 16 17 19 20 21 23]

>>> 1:35.select { :n |
>>> 	n.integerExponent(2).isEven
>>> }.differences
[2 1 1 2 2 2 1 1 2 1 1 2 1 1 2 2 2 1 1 2 2 2]
```

Sums of three squares,
OEIS [A000378](https://oeis.org/A000378):

```
>>> 0:23.select { :n |
>>> 	let k = n.integerExponent(2);
>>> 	k.isOdd | {
>>> 		n // (2 ^ k) % 8 != 7
>>> 	}
>>> }
[
	 0  1  2  3  4  5  6  8  9 10
	11 12 13 14 16 17 18 19 20 21
	22
]
```

Numbers that are the sum of four but no fewer nonzero squares,
OEIS [A004215](https://oeis.org/A004215):

```
>>> 1:120.select { :n |
>>> 	let m = n.integerExponent(4);
>>> 	n // (4 ^ m) % 8 = 7
>>> }
[
	  7  15  23  28  31
	 39  47  55  60  63
	 71  79  87  92  95
	103 111 112 119
]
```

Five-adic valuation of _n_,
OEIS [A112765](https://oeis.org/A112765):

```
>>> 1:22.integerExponent(5)
[0 0 0 0 1 0 0 0 0 1 0 0 0 0 1 0 0 0 0 1 0 0]
```

Greatest _k_ such that _6^k_ divides _n_,
OEIS [A122841](https://oeis.org/A122841):

```
>>> 1:22.integerExponent(6)
[0 0 0 0 0 1 0 0 0 0 0 1 0 0 0 0 0 1 0 0 0 0]
```

If _k_ appears, _3k_ does not,
OEIS [A007417](https://oeis.org/A007417):

```
>>> 1:53.select { :x |
>>> 	x.integerExponent(3).isEven
>>> }
[
	 1  2  4  5  7  8  9 10 11 13
	14 16 17 18 19 20 22 23 25 26
	28 29 31 32 34 35 36 37 38 40
	41 43 44 45 46 47 49 50 52 53
]
```

Powers of two in successive integers,
the binary carry sequence,
also called the ruler sequence,
OEIS [A007814](https://oeis.org/A007814):

~~~spl svg=A oeis=A007814
1L:127L.functionPlot { :n |
	n.integerExponent(2L)
}
~~~

![](Help/Image/integerExponent-A.svg)

A self-descriptive sequence,
terms at even indices are the sequence itself,
OEIS [A110963](https://oeis.org/A110963):

~~~spl svg=B oeis=A110963
1L:100L.collect { :n |
	{ :x |
		let a = x.integerExponent(2L);
		let b = x.bitShiftRight(a);
		(b + 1L) // 2L
	}.iterate(n, 2L)
}.scatterPlot
~~~

![](Help/Image/integerExponent-B.svg)

Number of zeroes at the end of _n_ when written in base ten,
OEIS [A122840](https://oeis.org/A122840):

~~~spl svg=C oeis=A122840
1:200.integerExponent(10).discretePlot
~~~

![](Help/Image/integerExponent-C.svg)

An experimental sequence by D.J. Sycamore,
OEIS [A366601](https://oeis.org/A366601):

~~~spl svg=D oeis=A366601
let a = { :n |
	let m = integerExponent(n, 2) + 1;
	bitShiftRight(n, m)
};
let c = [0];
250.timesRepeat {
	let x = c.last;
	let k = c.occurrencesOf(x);
	(k = 1).if {
		let i = a(x + 1);
		let j = c[i + 1];
		c.add!(j)
	} {
		c.add!(k - 1)
	}
};
c.scatterPlot
~~~

![](Help/Image/integerExponent-D.svg)

Count nonsingular complex Hermitian matrices,
OEIS [A037227](https://oeis.org/A037227):

~~~spl svg=E oeis=A037227
1:120.collect { :n |
	2 * n.integerExponent(2) + 1
}.scatterPlot
~~~

![](Help/Image/integerExponent-E.svg)

First differences of
complement of
exponent of the largest power of two dividing _(2n)!_,
OEIS [A279340](https://oeis.org/A279340):

~~~spl svg=F oeis=A279340
0L:99L.complement(
	0L:51L.collect { :n |
		(2L * n).!.integerExponent(2L)
	}
).differences.stepPlot
~~~

![](Help/Image/integerExponent-F.svg)

Two-adic valuation of _τ(n)_,
OEIS [A295664](https://oeis.org/A295664):

~~~spl svg=G oeis=A295664
1:120.collect { :n |
	0.divisorSigma(n).integerExponent(2)
}.discretePlot
~~~

![](Help/Image/integerExponent-G.svg)

Two-adic valuation of _σ(n)_,
OEIS [A336937](https://oeis.org/A336937):

~~~spl svg=H oeis=A336937
1:120.collect { :n |
	1.divisorSigma(n).integerExponent(2)
}.discretePlot
~~~

![](Help/Image/integerExponent-H.svg)

The binary expansion of _3n+1_,
substituting _01_ for all trailing _0_ following the odd part,
OEIS [A371094](https://oeis.org/A371094):

~~~spl svg=I oeis=A371094
0:150.collect { :n |
	let m = 1 + (3 * n);
	let e = m.integerExponent(2);
	(m * (2 ^ e)) + (((4 ^ e) - 1) / 3)
}.scatterPlot.log
~~~

![](Help/Image/integerExponent-I.svg)

Three-adic valuation of the bijective bit-reverse of _3n_,
OEIS [A280509](https://oeis.org/A280509):

~~~spl svg=J oeis=A280509
1:75.collect { :n |
	let a = (3 * n).integerReverse(2);
	let b = a * (3 * n).bitAnd(-3 * n);
	b.integerExponent(3)
}.discretePlot
~~~

![](Help/Image/integerExponent-J.svg)

Exchange two and three in the prime factorization of _n_,
OEIS [A064614](https://oeis.org/A064614):

~~~spl svg=K oeis=A064614
1:60.collect { :n |
	[
		n,
		3/2 ^ n.integerExponent(2),
		2/3 ^ n.integerExponent(3)
	].product
}.discretePlot
~~~

![](Help/Image/integerExponent-K.svg)

A sequence related to the ruler sequence _r_,
where _a(2n)=4a(n)-2^r(n)_,
OEIS [A220466](https://oeis.org/A220466):

~~~spl svg=L oeis=A220466
1:115.collect { :n |
	let p = n.integerExponent(2);
	let m = (n / (2 ^ p) + 1) / 2;
	let a = (4 ^ p) * (m - 1);
	let b = (2 ^ (p - 1)) * (1 + (2 ^ p));
	a + b
}.scatterPlot.log
~~~

![](Help/Image/integerExponent-L.svg)

Walk a rook along a square spiral,
OEIS [A308896](https://oeis.org/A308896):

~~~spl svg=M oeis=A308896
let k = 6;
let e = (2 * k + 1) ^ 2;
let h = List(2 * k + 1, 0L);
let v = List(2 * k + 1, 0L);
let z = (k + 1) * 1J1;
let n = 0;
let dir = 1;
let w = 1;
let a = [];
{ :break/0 |
	1.toDo(2) { :t |
		1.toDo(w) { :i |
			let [p, q] = z.realImaginary.L;
			let u = 1 + v[p].bitOr(h[q]);
			let x = u.integerExponent(2);
			n := n + 1;
			v[p] := v[p] + (2 ^ x);
			h[q] := h[q] + (2 ^ x);
			a.add!(x);
			(n = e).ifTrue {
				break()
			};
			z := z + dir
		};
		dir := dir * 0J1
	};
	w := w + 1
}.repeatForeverWithBreak;
a.scatterPlot
~~~

![](Help/Image/integerExponent-M.svg)

_b=3_,
greatest _k_ such that _3^k_ divides _n_,
OEIS [A007949](https://oeis.org/A007949):

~~~spl svg=N oeis=A007949
1:150.integerExponent(3)
.discretePlot
~~~

![](Help/Image/integerExponent-N.svg)

Deficiency minus binary weight,
OEIS [A294898](https://oeis.org/A294898):

~~~spl svg=O oeis=A294898
1L:115L.collect { :n |
	(2L * n).!.integerExponent(2L)
	-
	1L.divisorSigma(n)
}.discretePlot
~~~

![](Help/Image/integerExponent-O.svg)

The largest five-smooth divisor of _n_,
OEIS [A355582](https://oeis.org/A355582):

~~~spl svg=P oeis=A355582
1:65.collect { :n |
	[2 3 5].product { :b |
		b ^ n.integerExponent(b)
	}
}.discretePlot
~~~

![](Help/Image/integerExponent-P.svg)

Largest divisor of _n_ having the form _2^i×5^j_,
OEIS [A132741](https://oeis.org/A132741):

~~~spl svg=Q oeis=A132741
1:65.collect { :n |
	[2 5].product { :b |
		b ^ n.integerExponent(b)
	}
}.discretePlot
~~~

![](Help/Image/integerExponent-Q.svg)

A sequence related to the Josephus problem,
OEIS [A025480](https://oeis.org/A025480):

~~~spl svg=R oeis=A025480
1:84.collect { :n |
	let m = n.integerExponent(2);
	bitShiftRight(n, m + 1)
}.discretePlot
~~~

![](Help/Image/integerExponent-R.svg)

Numbers whose binary representation ends in an even number of zeroes,
OEIS [A003159](https://oeis.org/A003159):

~~~spl svg=S oeis=A003159
1:100.select { :n |
	n.integerExponent(2).isEven
}.discretePlot
~~~

![](Help/Image/integerExponent-S.svg)

Numbers whose binary expansion does not encode for any Schreier set,
OEIS [A373347](https://oeis.org/A373347):

~~~spl svg=T oeis=A373347
1:85.select { :n |
	n.hammingWeight
	>
	(n * 2).integerExponent(2)
}.discretePlot
~~~

![](Help/Image/integerExponent-T.svg)

First differences of numbers whose binary expansion does not encode for any Schreier set,
OEIS [A373360](https://oeis.org/A373360):

~~~spl svg=U oeis=A373360
1:85.select { :n |
	n.hammingWeight
	>
	(n * 2).integerExponent(2)
}.differences.stepPlot
~~~

![](Help/Image/integerExponent-U.svg)

Denominators of Woon’s Bernoulli tree,
OEIS [A106831](https://oeis.org/A106831):

~~~spl svg=V oeis=A106831
let a = Map { :n |
	(n = 0L).if {
		1L
	} {
		n.isOdd.if {
			2L * a[(n - 1L) // 2L]
		} {
			(2L + n.integerExponent(2L))
			*
			a[n // 2L]
		}
	}
};
a[1L .. 250L].scatterPlot.log
~~~

![](Help/Image/integerExponent-V.svg)

Value of _j_ in _n_-th number of form _4ⁱ7ʲ_,
OEIS [A025666](https://oeis.org/A025666):

~~~spl svg=W oeis=A025666
let n = 10L ^ 10L;
let m = n.log(4L).floor;
[0L .. m].collect { :i |
	let j = (n / (4L ^ i)).log(7L).floor;
	[0L .. j].collect { :k |
		(4L ^ i) * (7L ^ k)
	}
}.catenate
.sort!
.integerExponent(7L)
.scatterPlot
~~~

![](Help/Image/integerExponent-W.svg)

* * *

See also: ^, digitCount, factorInteger, integerDigits, log10, log2, rulerFunction

Guides: Bitwise Functions, Integer Functions

References:
_Mathematica_
[1](https://mathworld.wolfram.com/GreatestDividingExponent.html)
[2](https://reference.wolfram.com/language/ref/IntegerExponent.html),
_OEIS_
[1](https://oeis.org/A001511)
[2](https://oeis.org/A007814)
[3](https://oeis.org/A025480)
[4](https://oeis.org/A110963)
[5](https://oeis.org/A366601)
[6](https://oeis.org/A027868)
[7](https://oeis.org/A000120)
[8](https://oeis.org/A037227)
[9](https://oeis.org/A116882)
[10](https://oeis.org/A116883),
_W_
[1](https://en.wikipedia.org/wiki/P-adic_valuation)
[2](https://en.wikipedia.org/wiki/P-adic_number)

Further Reading: Levine 2006
