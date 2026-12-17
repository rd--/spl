# gcd

- _gcd(n₁, n₂)_
- _gcd([n₁ n₂ …])_

Answer the greatest common divisor of _n_,
the largest positive integer that divides each of the integers _n_.

Table for small _n_:

```
>>> gcd/2.table(2:4, 1:10)
[
	1 2 1 2 1 2 1 2 1 2;
	1 1 3 1 1 3 1 1 3 1;
	1 2 1 4 1 2 1 4 1 2
]
```

The binary form:

```
>>> 0.gcd(9)
9

>>> 4.gcd(6)
2

>>> 0.gcd(1)
1

>>> 1024.gcd(256)
256

>>> 1024.gcd(-256)
256

>>> 66.gcd(54) * 66.lcm(54)
66 * 54
```

The unary form:

```
>>> [2 6 10].gcd
2

>>> [2 6 10].reduce(gcd/2)
2

>>> [-12 9 57].gcd
3
```

At `Fraction`:

```
>>> 7/3.gcd(4/1)
1/3

>>> 7/3.gcd(4L)
1/3

>>> 4L.gcd(7/3)
1/3

>>> [1/3 2/5 3/7 1/1].gcd
1/105
```

The unary, or one-argument, form is identity for positive integers & `zero` for empty collections:

```
>>> [5].gcd
5

>>> [].gcd
0
```

Gcd threads elementwise over lists:

```
>>> [3 7 40].collect { :each |
>>> 	12.gcd(each)
>>> }
[3 1 4]

>>> [3 7 40].gcd(12)
[3 1 4]

>>> 12.gcd([3 7 40])
[3 1 4]
```

Compute for large integers:

```
>>> let a = 20L.factorial;
>>> let b = 10L ^ 100L + 3L;
>>> gcd(a, b)
7
```

In a divisibility network, two numbers are connected if they share a common divisor:

```
>>> 1:9.tuples(2).select { :each |
>>> 	let [i, j] = each;
>>> 	i < j & {
>>> 		i.gcd(j) > 1
>>> 	}
>>> }
[2 4; 2 6; 2 8; 3 6; 3 9; 4 6; 4 8; 6 8; 6 9]
```

For `zero` and `one`, `gcd` is analogous to logical or:

```
>>> gcd/2.table([0 1], [0 1])
[0 1; 1 1]

>>> ||.table([false true], [false true])
[false true; true true]
```

Real rational numbers:

```
>>> [1/3 2/5 3/7].gcd
1/105
```

Table of the first one hundred integers,
called the greatest common divisor matrix,
reading by antidiagonals gives the sequence
OEIS [A003989](https://oeis.org/A003989):

```
>>> gcd/2.table(1:10, 1:10)
[
	1  1  1  1  1  1  1  1  1  1;
	1  2  1  2  1  2  1  2  1  2;
	1  1  3  1  1  3  1  1  3  1;
	1  2  1  4  1  2  1  4  1  2;
	1  1  1  1  5  1  1  1  1  5;
	1  2  3  2  1  6  1  2  3  2;
	1  1  1  1  1  1  7  1  1  1;
	1  2  1  4  1  2  1  8  1  2;
	1  1  3  1  1  3  1  1  9  1;
	1  2  1  2  5  2  1  2  1 10
]
```

Use `eulerPhi` to compute `gcd`:

```
>>> 24.divisors
>>> .intersection(12.divisors)
>>> .collect(eulerPhi/1)
>>> .sum
12

>>> 24.gcd(12)
12
```

The determinant of the matrix of pairwise greatest common divisors is related to Euler’s totient function:

```
>>> 1:6.collect { :n |
>>> 	outer(gcd/2, 1:n, 1:n)
>>> 	.determinant
>>> }
[1 1 2 4 16 32]

>>> 1:6.collect { :n |
>>> 	1:n.product(eulerPhi/1)
>>> }
[1 1 2 4 16 32]
```

Eleven-rough numbers,
numbers not divisible by 2, 3, 5 or 7,
OEIS [A008364](https://oeis.org/A008364):

```
>>> 1:150.select { :x |
>>> 	x.gcd(210) = 1
>>> }
[
	  1  11  13  17  19
	 23  29  31  37  41
	 43  47  53  59  61
	 67  71  73  79  83
	 89  97 101 103 107
	109 113 121 127 131
	137 139 143 149
]
```

Always returns a non-negative result:

```
>>> -12.gcd(-8)
4

>>> -12.signedGcd(-8)
-4
```

`gcd` of numbers with three,
OEIS [A109007](https://oeis.org/A109007):

```
>>> gcd(0:20, 3)
[3 1 1 3 1 1 3 1 1 3 1 1 3 1 1 3 1 1 3 1 1]
```

`gcd` of numbers with twelve,
OEIS [A109015](https://oeis.org/A109015):

~~~spl svg=A oeis=A109015
1:72.gcd(12).discretePlot
~~~

![](Help/Image/gcd-A.svg)

Matrix plot of table:

~~~spl png=B
let t = gcd/2.table(1:100, 1:100);
(1 - t.rescale).Greymap
~~~

![](Help/Image/gcd-B.png)

Fibonacci numbers:

~~~spl png=C
let n = 1:100.fibonacciNumber;
let m = { :j :k |
	n[j].gcd(n[k])
}.table(1:100, 1:100);
(1 - (m % n[11]).rescale)
.Greymap
~~~

![](Help/Image/gcd-C.png)

Form the greatest common divisors of one with rational numbers:

~~~spl svg=D
17.fareySequence.collect { :n |
	1.gcd(n)
}.discretePlot
~~~

![](Help/Image/gcd-D.svg)

Matrix plot of first one-hundred and twenty-one places:

~~~spl svg=E
gcd/2.table(1:11, 1:11).matrixPlot
~~~

![](Help/Image/gcd-E.svg)

Groups of order _2n_ that have _Z/nZ_ as a subgroup,
OEIS [A147848](https://oeis.org/A147848):

~~~spl svg=F oeis=A147848
1:85.collect { :n |
	1:n.sum { :k |
		(n % k = 0).if {
			1:2.sum { :j |
				(gcd(k, n / k) = j).if {
					j
				} {
					0
				}
			}
		} {
			0
		}
	}
}.scatterPlot
~~~

![](Help/Image/gcd-F.svg)

Numerators in canonical bijection from positive integers to positive rationals,
OEIS [A020652](http://oeis.org/A020652):

~~~spl svg=G oeis=A020652
let a = [];
1.toDo(23) { :d |
	1.toDo(d - 1) { :n |
		(gcd(n, d) = 1).ifTrue {
			a.add!(n)
		}
	}
};
a.scatterPlot
~~~

![](Help/Image/gcd-G.svg)

Denominators in canonical bijection from positive integers to positive rationals,
OEIS [A020653](http://oeis.org/A020653):

~~~spl svg=H oeis=A020653
1:23.collect { :n |
	let m = n - 1;
	1:m.collect { :i |
		i % n
	}.gcd(n)
	.indicesOf(1)
	.reverse
}.catenate.scatterPlot
~~~

![](Help/Image/gcd-H.svg)

Greatest common divisor of _n!_ and _n^n_,
OEIS [A051696](http://oeis.org/A051696):

~~~spl svg=I oeis=A051696
(1L .. 200L).collect { :n |
	gcd(n.!, n ^ n)
}.scatterPlot.log
~~~

![](Help/Image/gcd-I.svg)

Numerators in canonical bijection from positive integers to positive rationals _≤1_,
OEIS [A038566](http://oeis.org/A038566):

~~~spl svg=J oeis=A038566
1:23.collect { :n |
	1:n.select { :i |
		n.gcd(i) = 1
	}
}.catenate.scatterPlot
~~~

![](Help/Image/gcd-J.svg)

`gcd` of _n_ and _2^n-1_,
OEIS [A014491](https://oeis.org/A014491):

~~~spl svg=K oeis=A014491
(
	1L:100L.collect { :n |
		n.gcd(2L ^ n - 1L)
	} - 1
).discretePlot
~~~

![](Help/Image/gcd-K.svg)

Enumeration of rationals sorted by sum on components,
numerators,
OEIS [A182972](https://oeis.org/A182972):

~~~spl svg=L oeis=A182972
4:35.collect { :n |
	let k = (n - 1) // 2;
	1:k.select { :i |
		(i.gcd(n - 1) = 1)
	}
}.catenate.scatterPlot
~~~

![](Help/Image/gcd-L.svg)

Enumeration of rationals sorted by sum on components,
denominators,
OEIS [A182973](https://oeis.org/A182973):

~~~spl svg=M oeis=A182973
4:35.collect { :n |
	let k = (n - 1) // 2;
	n - 1 - 1:k.select { :i |
		(i.gcd(n - 1) = 1)
	}
}.catenate.scatterPlot
~~~

![](Help/Image/gcd-M.svg)

Primes and then products of adjacent terms divided by square of `gcd`,
OEIS [A255483](https://oeis.org/A255483):

~~~spl svg=N oeis=A255483
let t = { :n :m |
	(n = 0L).if {
		m.prime
	} {
		let a = t(n - 1L, m);
		let b = t(n - 1L, m + 1L);
		a * b / (gcd(a, b) ^ 2L)
	}
};
0L:12L.triangularArray { :d :n |
	t(n, 1L + d - n)
}.catenate.scatterPlot.log
~~~

![](Help/Image/gcd-N.svg)

_gcd(k+n/k)_, where _k_ is over all divisors of _n_,
OEIS [A143771](https://oeis.org/A143771):

~~~spl svg=O oeis=A143771
1:85.collect { :n |
	n.divisors.collect { :d |
		d + (n / d)
	}.gcd
}.discretePlot
~~~

![](Help/Image/gcd-O.svg)

Triangle read by rows,
_gcd(k,⌈(n/k))_,
OEIS [A120889](https://oeis.org/A120889),
minus one:

~~~spl svg=P oeis=A120889
let a = 1:13.triangularArray { :n :k |
	k.gcd((n / k).ceiling)
};
(a.catenate - 1).discretePlot
~~~

![](Help/Image/gcd-P.svg)

Triangle in which row _n_ has the _n_ smallest numbers coprime to _n_,
OEIS [A077581](https://oeis.org/A077581):

~~~spl svg=Q oeis=A077581
1:23.collect { :n |
	let m = n.square;
	1:m.select { :x |
		gcd(x, n) = 1
	}.take(n)
}.catenate.scatterPlot
~~~

![](Help/Image/gcd-Q.svg)

A sequence that shifts left under `gcd`-convolution with itself,
OEIS [A007464](https://oeis.org/A007464):

~~~spl svg=R oeis=A007464
let a = Map { :n |
	(n < 2).if {
		1
	} {
		let m = n - 1;
		0:m.sum { :k |
			gcd(a[k], a[n - k - 1])
		}
	}
};
a[0 .. 65].discretePlot
~~~

![](Help/Image/gcd-R.svg)

The size of the group _Qp(n)⋆/(Qp(n)⋆)^k_,
OEIS [A370067](https://oeis.org/A370067):

~~~spl svg=S oeis=A370067
1:23.antidiagonalArray { :n :k |
	let p = n.prime;
	let e = k.integerExponent(p);
	[
		k,
		p ^ e,
		(p - 1).gcd(k / (p ^ e)),
		(p = 2 & { e >= 1 }).boole + 1
	].product
}.collect(reverse/1).catenate
.scatterPlot.log
~~~

![](Help/Image/gcd-S.svg)

* * *

See also: Fraction, ||, chineseRemainder, divisible, euclideanAlgorithm, extendedGcd, isCoprime, isPrime, lcm, signedGcd

Guides: Integer Functions

References:
_Apl_
[1](https://aplwiki.com/wiki/GCD),
_J_
[1](https://code.jsoftware.com/wiki/Vocabulary/plusdot#dyadic),
_Haskell_
[1](https://hackage.haskell.org/package/base/docs/Prelude.html#v:gcd),
_Mathematica_
[1](https://mathworld.wolfram.com/GreatestCommonDivisor.html)
[2](https://reference.wolfram.com/language/ref/GCD.html)
[3](https://reference.wolfram.com/language/ref/PolynomialGCD.html),
_OEIS_
[1](https://oeis.org/A008364)
[2](https://oeis.org/A003989)
[3](https://oeis.org/A147848),
_Smalltalk_
5.6.5.12,
_W_
[1](https://en.wikipedia.org/wiki/Greatest_common_divisor)
[2](https://en.wikipedia.org/wiki/Polynomial_greatest_common_divisor)
[3](https://en.wikipedia.org/wiki/GCD_matrix)

Categories: Arithmetic
