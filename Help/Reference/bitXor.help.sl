# bitXor

- _bitXor(i, j)_

Answer bitwise exclusive or of _i_ and _j_.
Also Nim-sum, written _i⊕j_.

```
>>> 2b0011.bitXor(2b0101)
2b0110

>>> 16b5A463CA6.bitXor(16b67376856)
16b3D7154F0
```

Truth table:

```
>>> bitXor/2.table([1 0], [1 0])
[
	0 1;
	1 0
]
```

The `bitXor` of nine and fifteen is six:

```
>>> 2b1001.bitXor(2b1111)
2b0110

>>> 9L.bitXor(15L)
6L

>>> 9.0.bitXor(15.0)
6.0
```

The `bitXor` of sixty-one and fifteen is fifty:

```
>>> 61.bitXor(15)
50

>>> [61 15 50].collect { :each |
>>> 	each.integerDigits(2, 6)
>>> }
[
	1 1 1 1 0 1;
	0 0 1 1 1 1;
	1 1 0 0 1 0
]
```

The Cayley table of _Z2^3_:

```
>>> bitXor/2.table(0:7, 0:7)
[
	0 1 2 3 4 5 6 7;
	1 0 3 2 5 4 7 6;
	2 3 0 1 6 7 4 5;
	3 2 1 0 7 6 5 4;
	4 5 6 7 0 1 2 3;
	5 4 7 6 1 0 3 2;
	6 7 4 5 2 3 0 1;
	7 6 5 4 3 2 1 0
]
```

Left half of the Cayley table of _Z2^4_,
also the binary 4-tuples combined by `bitXor`:

```
>>> bitXor/2.table(0:15, 0:15)
>>> .collect { :each | each.first(8) }
[
	 0  1  2  3  4  5  6  7;
	 1  0  3  2  5  4  7  6;
	 2  3  0  1  6  7  4  5;
	 3  2  1  0  7  6  5  4;
	 4  5  6  7  0  1  2  3;
	 5  4  7  6  1  0  3  2;
	 6  7  4  5  2  3  0  1;
	 7  6  5  4  3  2  1  0;
	 8  9 10 11 12 13 14 15;
	 9  8 11 10 13 12 15 14;
	10 11  8  9 14 15 12 13;
	11 10  9  8 15 14 13 12;
	12 13 14 15  8  9 10 11;
	13 12 15 14  9  8 11 10;
	14 15 12 13 10 11  8  9;
	15 14 13 12 11 10  9  8
]
```

At `Integer`:

```
>>> 2166136261L.bitXor(70)
2166136195L
```

Siteswap transition sequence,
in siteswaps the number of 1-bits is a constant:

```
>>> [5 2 5 1 2 6 3 3 0 4]
>>> .foldList(2b111) { :n :k |
>>> 	n.bitXor(1 << k) - 1 // 2
>>> }
[
	2b000111 2b010011 2b001011
	2b010101 2b001011 2b000111
	2b100011 2b010101 2b001110
	2b000111 2b001011
]
```

Threads over lists:

```
>>> let n = 4;
>>> let a = [0 .. n - 1];
>>> bitXor(a, a // 2)
[0 1 3 2]
```

One-dimensional cellular automaton _Rule 90_,
OEIS [A038183](https://oeis.org/A038183):

```
>>> { :n |
>>> 	n.bitXor(n * 4)
>>> }.nestList(1, 12)
[
	1 5 17 85 257 1285 4369 21845 65537
	327685 1114129 5570645 16843009
]
```

Primes congruent to five or seven modulo eight,
OEIS [A003628](https://oeis.org/A003628):

```
>>> 1:27.prime.select { :p |
>>> 	p.bitXor(5) = (p - 5)
>>> }
[5 7 13 23 29 31 37 47 53 61 71 79 101 103]
```

Gray encoding of _n_,
scatter plot,
OEIS [A003188](https://oeis.org/A003188):

~~~spl svg=A oeis=A003188
0:250.collect { :n |
	(n / 2).floor.bitXor(n)
}.scatterPlot
~~~

![](Help/Image/bitXor-A.svg)

Matrix plot of `bitXor`:

~~~spl png=B
let n = 127;
(bitXor/2.array([n n]) / n).Greymap
~~~

![](Help/Image/bitXor-B.png)

Gray encoding of _n_,
line plot,
OEIS [A003188](https://oeis.org/A003188):

~~~spl svg=C oeis=A003188
{ :i |
	i.bitXor((i / 2).floor)
}.table(1:64).linePlot
~~~

![](Help/Image/bitXor-C.svg)

Plot a grid satisfying _xor(a,b)<n_:

~~~spl svg=D
let n = 5;
{ :a :b |
	(a.bitXor(b) < n).boole
}.table(0:15, 0:15).matrixPlot
~~~

![](Help/Image/bitXor-D.svg)

The Nim-sum table,
the antidiagonals of the Cayley table,
OEIS [A003987](https://oeis.org/A003987):

```
>>> 0:13.triangularArray { :a :b |
>>> 	b.bitXor(a - b)
>>> }
[
	0;
	1 1;
	2 0 2;
	3 3 3 3;
	4 2 0 2 4;
	5 5 1 1 5 5;
	6 4 6 0 6 4 6;
	7 7 7 7 7 7 7 7;
	8 6 4 6 0 6 4 6 8;
	9 9 5 5 1 1 5 5 9 9;
	10 8 10 4 2 0 2 4 10 8 10;
	11 11 11 11 3 3 3 3 11 11 11 11;
	12 10 8 10 12 2 0 2 12 10 8 10 12;
	13 13 9 9 13 13 1 1 13 13 9 9 13 13
]
```

The Nim-sum table,
OEIS [A003987](https://oeis.org/A003987):

~~~spl svg=E oeis=A003987
0:20.triangularArray { :a :b |
	b.bitXor(a - b)
}.catenate.scatterPlot
~~~

![](Help/Image/bitXor-E.svg)

Replace each pair of adjacent bits with their sum,
OEIS [A038554](https://oeis.org/A038554):

~~~spl svg=F oeis=A038554
0:250.collect { :n |
	let a = (n / 2).floor.bitXor(n);
	a - (2 ^ a.log2.floor)
}.scatterPlot
~~~

![](Help/Image/bitXor-F.svg)

Table for binary multiplication without carries,
OEIS [A048720](https://oeis.org/A048720):

~~~spl svg=G oeis=A048720
let inverse = { :n |
	(1.0 + (1.0 + (8.0 * n)).sqrt / 2.0).floor
};
let multiply = { :n :m |
	let s = 0.0;
	{
		n > 0.0
	}.whileTrue {
		(1.0 = (n % 2.0)).ifTrue {
			s := s.bitXor(m)
		};
		n := (n / 2.0).floor;
		m := m * 2.0
	};
	s
};
(0.0 .. 250.0).collect { :n |
	let i = n.inverse;
	let a = (i - 1.0) * (i / 2.0 + 1.0) - n;
	let b = n - ((i * (i - 1.0)) / 2.0);
	multiply(a, b)
}.scatterPlot
~~~

![](Help/Image/bitXor-G.svg)

Binary coding of a polynomial over _GF(2)_,
Arndt’s blue code,
OEIS [A193231](https://oeis.org/A193231):

~~~spl svg=H oeis=A193231
let a = Map { :n |
	[
		{ n <= 1 } -> { n },
		{ n.isEven } -> {
			let m = a[n // 2];
			bitXor(2 * m, m)
		},
		{ n.isOdd } -> {
			let m = a[(n - 1) // 2];
			bitXor(m, 2 * m + 1)
		}
	].which
};
a[0 .. 127].scatterPlot
~~~

![](Help/Image/bitXor-H.svg)

Implement and plot a simple linear-feedback shift register used by Nintendo,
the low two bits are _Xor_-ed,
all bits are shifted right by one,
and the result of the _Xor_ is put into the now-empty high bit:

~~~spl svg=I
{ :x |
	let a = x.bitAt(1);
	let b = x.bitAt(2);
	let c = a.bitXor(b);
	let d = c.bitShiftLeft(14);
	x.bitShiftRight(1).bitOr(d)
}.nestList(16b7FFF, 127).scatterPlot
~~~

![](Help/Image/bitXor-I.svg)

The bitwise _Xor_ of the squares of first _n_ natural numbers,
OEIS [A145768](https://oeis.org/A145768):

~~~spl svg=J oeis=A145768
bitXor/2
.foldList(0, 0L:125 ^ 2)
.allButFirst
.discretePlot
~~~

![](Help/Image/bitXor-J.svg)

The bitwise _Xor_ of the first _n_ triangular numbers,
OEIS [A193232](https://oeis.org/A193232):

~~~spl svg=K oeis=A193232
0:150.collect { :n |
	0:n
	.prefixSum
	.reduce(bitXor/2)
}.discretePlot
~~~

![](Help/Image/bitXor-K.svg)

Prefix sum of exclusive or of adjacent integers,
_n⊕(n-1)_,
OEIS [A080277](https://oeis.org/A080277):

~~~spl svg=L oeis=A080277
1:125.collect { :n |
	n.bitXor(n - 1)
}.prefixSum.stepPlot
~~~

![](Help/Image/bitXor-L.svg)

Exclusive or of adjacent integers,
_n⊕(n-1)_,
OEIS [A038712](https://oeis.org/A038712):

~~~spl svg=M oeis=A038712
1:125.collect { :n |
	n.bitXor(n - 1)
}.discretePlot.log
~~~

![](Help/Image/bitXor-M.svg)

A variant of the Van Eck sequence,
c.f. `vanEckSequence`,
OEIS [A340488](http://oeis.org/A340488):

~~~spl svg=N oeis=A340488
let a = [0];
let r = [0];
0.toDo(250) { :n |
	let x = a.last;
	let y = nil;
	(x + 1 > r.size).ifTrue {
		r.add!(0)
	};
	y := x.bitXor(r[x + 1]);
	r[x + 1] := r[x + 1] + 1;
	a.add!(y)
};
a.scatterPlot
~~~

![](Help/Image/bitXor-N.svg)

Nim-sum table,
lower left triangle,
read by rows,
OEIS [A051933](https://oeis.org/A051933):

~~~spl svg=O oeis=A051933
0:19.triangularArray(bitXor/2)
.catenate.scatterPlot
~~~

![](Help/Image/bitXor-O.svg)

Sprague-Grundy value for Grundy’s game when starting with _n_ tokens,
OEIS [A002188](https://oeis.org/A002188):

~~~spl svg=P oeis=A002188
let k = 200;
let a = List(k + 2, 0);
0.toDo(k) { :i |
	let e = List(i // 2 + 1, 0);
	1.toDo((i + 1) // 2 - 1) { :j |
		let k = i - j;
		let l = a[j + 1].bitXor(a[k + 1]);
		e[l + 1] := 1
	};
	a[i + 1] := e.indexOf(0) - 1
};
a.allButLast.scatterPlot
~~~

![](Help/Image/bitXor-P.svg)

Logical convolution,
OEIS [A142149](https://oeis.org/A142149):

~~~spl svg=Q oeis=A142149
0:200.collect { :n |
	n.isOdd.if {
		n
	} {
		n.bitXor(n // 2)
	}
}.discretePlot
~~~

![](Help/Image/bitXor-Q.svg)

Exclusive or of _n_ and _2n_,
reversing binary representation of _-n_,
OEIS [A048724](https://oeis.org/A048724),
also
OESI [A048726](https://oeis.org/A048726) when multiplied by two:

~~~spl svg=R oeis=A048724
0:127.collect { :n |
	n.bitXor(2 * n)
}.scatterPlot
~~~

![](Help/Image/bitXor-R.svg)

Exclusive or of _n_ and _4n_,
OEIS [A048725](https://oeis.org/A048725):

~~~spl svg=S oeis=A048725
0:127.collect { :n |
	n.bitXor(4 * n)
}.scatterPlot
~~~

![](Help/Image/bitXor-S.svg)

Reversing binary representation of _n_,
OEIS [A065621](https://oeis.org/A065621):

~~~spl svg=T oeis=A065621
0:127.collect { :n |
	n.bitXor(2 * n + 1)
}.scatterPlot
~~~

![](Help/Image/bitXor-T.svg)

Difference betwen _3n_ and exclusive or of _n_ and _2n_,
OEIS [A048728](https://oeis.org/A048728):

~~~spl svg=U oeis=A048728
0:127.collect { :n |
	(3 * n) - n.bitXor(2 * n)
}.scatterPlot
~~~

![](Help/Image/bitXor-U.svg)

_n⊻P(n)_,
OEIS [A070883](https://oeis.org/A070883):

~~~spl svg=V oeis=A070883
1:85.collect { :n |
	n.bitXor(n.prime)
}.scatterPlot
~~~

![](Help/Image/bitXor-V.svg)

* * *

See also: bitAnd, bitNot, bitOr, xor

Guides: Bitwise Functions, Boolean Functions, Integer Sequence Functions

References:
_Mathematica_
[1](https://mathworld.wolfram.com/XOR.html)
[2](https://reference.wolfram.com/language/ref/BitXor.html),
_OEIS_
[1](https://oeis.org/A003188)
[2](https://oeis.org/A048720)
[3](https://oeis.org/A193231)
[4](https://oeis.org/A145768)
[5](https://oeis.org/A193232),
_Smalltalk_
5.6.5.9,
_W_
[1](https://en.wikipedia.org/wiki/Exclusive_or)
[2](https://en.wikipedia.org/wiki/Bitwise_XOR)

Unicode: U+22BB ⊻ Xor; U+2295 ⊕ Circled Plus
