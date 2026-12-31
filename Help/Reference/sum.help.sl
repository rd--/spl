# sum

- _sum(c)_
- _sum(c, f/1)_

Answer the sum of all the elements in the collection _c_.

At `List`:

```
>>> [4 5 6].sum
15

>>> [1 2 3 5 7 9].sum
27

>>> [1.pi 1 4 1.e 7 8].sum
25.8599

>>> (1:10 ^ 2)
>>> .sum
385
```

At `Range`,
the `sum` is calculated directly using a closed form:

```
>>> 1:9.sum
45

>>> 9 * (9 + 1) / 2
45

>>> 1:9.sum(identity/1)
45

>>> 1:9.reduce(+)
45

>>> (3, 5 .. 27).sum
195

>>> let k = 27 - 3 / 2 + 1;
>>> k * ((k - 1) * 2 + (3 * 2)) / 2
195

>>> (2 .. 1000).sum
500499

>>> (23L, 37L .. 26781361428314L).sum
25615761426939509660643648L

>>> (1, 1.01 .. 5).sum
1198
```

Column-wise sums of a matrix:

```
>>> [1 2 3; 4 5 6; 7 8 9]
>>> .sum
[12 15 18]

>>> [1 2 3; 4 5 6; 7 8 9]
>>> .transpose
>>> .collect(sum/1)
[12 15 18]

>>> [1 2; 3 4; 5 6].sum
[9 12]
```

Row-wise sums of a matrix:

```
>>> [1 2 3; 4 5 6; 7 8 9]
>>> .collect(sum/1)
[6 15 24]

>>> [1 2 3; 4 5 6; 7 8 9]
>>> .transpose
>>> .sum
[6 15 24]

>>> [1 2; 3 4; 5 6].collect(sum/1)
[3 7 11]
```

Total sum of a matrix:

```
>>> [1 2 3; 4 5 6; 7 8 9].sum.sum
45
```

Sum is implemented efficiently for `Multiset` as a sum of products:

```
>>> Multiset([3 3 3 5 5 5 5 5], ==).sum
(3 * 3) + (5 * 5)
```

The sum of an empty collection is the `Integer` `zero`:

```
>>> [].sum
0L

>>> [].sum.isInteger
true
```

Difference between a sum squared, and the sum of squares:

```
>>> let x = 1:100;
>>> (x.sum ^ 2) - (x ^ 2).sum
25502500 - 338350
```

The binary form applies the function _f_ to each element before summing:

```
>>> 1L:10L.sum(square/1)
385L

>>> 1L:10L.square.sum
385L

>>> [1 3 5 7 9].sum(square/1)
165

>>> [1 3 5 7 9].square.sum
165

>>> 1:5.sum { :n |
>>> 	n.isOdd.boole
>>> }
3
```

An instance of a family of cutoff, or weighting, functions that answer _-1/12_ for a partial sum of the integers:

```
>>> let n = 5.0;
>>> (1.0 .. 99.0).sum { :x |
>>> 	x * (x / n).-.exp * (x / n).cos
>>> }
-1/12
```

Number of trees with _n_ unlabeled nodes,
OEIS [A000055](https://oeis.org/A000055)

```
>>> let b/1 = { :n |
>>> 	(n < 2L).if {
>>> 		n
>>> 	} {
>>> 		let m = n - 1L;
>>> 		1L:m.sum { :j |
>>> 			j.divisors.sum { :d |
>>> 				d * b(d) * b(n - j)
>>> 			}
>>> 		} // m
>>> 	}
>>> }.memoize(true);
>>> let a/1 = { :n |
>>> 	(n = 1L).if {
>>> 		1L
>>> 	} {
>>> 		let c = 0L:n.sum { :k |
>>> 			b(k) * b(n - k)
>>> 		} - (n % 2L = 0L).if {
>>> 			b(n // 2L)
>>> 		} {
>>> 			0L
>>> 		};
>>> 		b(n) - (c // 2L)
>>> 	}
>>> }.memoize(true);
>>> 1L:20L.collect(a/1)
[
	1 1 1 2 3
	6 11 23 47 106
	235 551 1301 3159 7741
	19320 48629 123867 317955 823065
]
```

Number of ways to cover an _n_-set,
OEIS [A003465](https://oeis.org/A003465):

```
>>> 0L:6.collect { :n |
>>> 	0L:n.sum { :j |
>>> 		let a = binomial(n, j);
>>> 		let b = 2L ^ (2L ^ (n - j) - 1L);
>>> 		(-1L ^ j) * a * b
>>> 	}
>>> }
[
	1
	1
	5
	109
	32297
	2147321017
	9223372023970362989L
]
```

Molien series for three-dimensional group _[2,n]=*22n_,
OEIS [A008728](https://oeis.org/A008728):

```
>>> 0L:39L.collect { :n |
>>> 	let m = n + 10L;
>>> 	0L:m.sum { :j |
>>> 		(j / 10L).floor
>>> 	}
>>> }
[
	 1  2  3  4  5  6  7  8  9  10
	12 14 16 18 20 22 24 26 28  30
	33 36 39 42 45 48 51 54 57  60
	64 68 72 76 80 84 88 92 96 100
]

>>> [2 -1 0 0 0 0 0 0 0 1 -2 1]
>>> .linearRecurrence(
>>> 	[1 2 3 4 5 6 7 8 9 10 12 14], 40
>>> )
[
	 1  2  3  4  5  6  7  8  9  10
	12 14 16 18 20 22 24 26 28  30
	33 36 39 42 45 48 51 54 57  60
	64 68 72 76 80 84 88 92 96 100
]
```

Numbers that can be written as the sum of three of their divisors,
not necessarily distinct,
OEIS [A355200](https://oeis.org/A355200):

```
>>> let v = [3 4 6];
>>> 1:40.select { :n |
>>> 	1:3.sum { :i |
>>> 		(n % v[i] = 0).boole
>>> 	} > 0
>>> }
[
	 3  4  6  8  9 12 15 16 18 20
	21 24 27 28 30 32 33 36 39 40
]
```

Evaluate symbolically:

```
>> [`x` `y` `z`].sum
(+ (+ x y) z)
```

A matrix of transition probabilities,
columns sum to `one` (Xenakis 1992, p.89):

```
>>> [
>>> 	021 357 084 189 165 204 408 096;
>>> 	084 089 076 126 150 136 072 144;
>>> 	084 323 021 126 150 036 272 144;
>>> 	336 081 019 084 135 024 048 216;
>>> 	019 063 336 171 110 306 102 064;
>>> 	076 016 304 114 100 204 018 096;
>>> 	076 057 084 114 100 054 068 096;
>>> 	304 014 076 076 090 036 012 144
>>> ].transpose.collect(sum/1) / 1000
[1 1 1 1 1 1 1 1]
```

_1+R_,
OEIS [A073115](https://oeis.org/A073115):

```
>>> 0:9.sum { :k |
>>> 	0.5 ^ (k * 1.goldenRatio).floor
>>> }
1 + 1.rabbitConstant
```

The decimal expansions of constants defined by binary sums involving Beatty sequences,
OEIS [A119809](https://oeis.org/A119809)
and
OEIS [A119812](https://oeis.org/A119812):

```
>>> let c = 'Sqrt(2)'.namedConstant;
>>> [c, c / 2L].collect { :t |
>>> 	1L:10L.collect { :n |
>>> 		let k = 10L * n;
>>> 		let x = 1L:k.sum { :m |
>>> 			(t * m).floor / (2L ^ m)
>>> 		};
>>> 		(x * (10L ^ n)).floor % 10L
>>> 	}
>>> }
[
	3 2 2 5 8 8 5 2 2 5;
	8 5 8 2 6 7 6 5 6 4
]
```

Number of binary trees of height _n_,
OEIS [A001699](https://oeis.org/A001699):

```
>>> let a = Map { :n |
>>> 	(n = 0).if {
>>> 		1
>>> 	} {
>>> 		let m = n - 2;
>>> 		2 * a[n - 1]
>>> 		* 0:m.sum { :k | a[k] }
>>> 		+ a[n - 1].square
>>> 	}
>>> };
>>> a[0 .. 7]
[
	1
	1
	3
	21
	651
	457653
	210065930571
	44127887745696109598901L
]
```

Sum previous terms at offset divisors,
OEIS [A281488](https://oeis.org/A281488):

~~~spl svg=A oeis=A281488
let a = [1];
2:200.do { :n |
	let m = n - 1;
	a.add!(
		1:m.select { :d |
			(n - 2) % d = 0
		}.sum { :d |
			a[d]
		}.negate
	)
};
a.scatterPlot.logScale
~~~

![](Help/Image/sum-A.svg)

Recursive two-parameter sequence allowing Ramanujan’s sum calculation,
OEIS [A282634](https://oeis.org/A282634):

~~~spl svg=B oeis=A282634
let b/2 = { :n :m |
	(n = 1L).if {
		(m = 0L).boole
	} {
		(n > 1L).if {
			b(n - 1L, m)
			-
			b(n - 1L, m - n + 1L)
		} {
			0L
		}
	}
}.memoize(true);
(1L .. 17L).collect { :n |
	(0L .. n - 1L).collect { :m |
		let o = (n - 1L) / 2L - (m / n);
		(0L .. o.round).sum { :i |
			b(n, i * n + m)
		}
	}
}.catenate.discretePlot
~~~

![](Help/Image/sum-B.svg)

Count number of partitions combining with _inclusive or_,
OEIS [A054244](https://oeis.org/A054244):

~~~spl svg=C oeis=A054244
let f = { :n |
	0L:n.sum { :k |
		let a = binomial(n, k);
		let b = 2L ^ (2L ^ (n - k));
		(-1L ^ k) * a * b
	} / 2L
};
1L:200L.collect { :n |
	f(n.digitCount(2L, 1L))
}.scatterPlot.log
~~~

![](Help/Image/sum-C.svg)

Euler transform of _-3,-3,-2_,
OEIS [A005928](https://oeis.org/A005928):

~~~spl svg=D oeis=A005928
let u = [1 -1 -3 1 -1 3 1 -1 0];
0:150.collect { :n |
	(n < 1).if {
		(n = 0).boole
	} {
		-3 * n.divisors.sum { :d |
			u[d.mod(9, 1)]
		}
	}
}.discretePlot
~~~

![](Help/Image/sum-D.svg)

_b⊛c_ where _b(h)=h_ and _c(h)=h+n-1_,
OEIS [A213500](https://oeis.org/A213500):

~~~spl svg=E oeis=A213500
1:13.antidiagonalArray { :n :k |
	let m = k - 1;
	0:m.sum { :i |
		(k - i) * (n + i)
	}
}.catenate.scatterPlot
~~~

![](Help/Image/sum-E.svg)

_Σi^2*-1^i_ for _n:2n_,
OEIS [A225144](https://oeis.org/A225144):

~~~spl svg=F oeis=A225144
1:65.collect { :n |
	(n .. n * 2).sum { :i |
		(i ^ 2) * (-1 ^ i)
	}
}.discretePlot
~~~

![](Help/Image/sum-F.svg)

_Σ0:n𝒙|n_,
OEIS [A224915](https://oeis.org/A224915):

~~~spl svg=G oeis=A224915
0:63.collect { :n |
	0:n.sum { :i |
		n.bitXor(i)
	}
}.discretePlot
~~~

![](Help/Image/sum-G.svg)

_Σ0:n|n_,
OEIS [A350093](https://oeis.org/A350093):

~~~spl svg=H oeis=A350093
0:63.collect { :n |
	0:n.sum { :i |
		n.bitOr(i)
	}
}.discretePlot
~~~

![](Help/Image/sum-H.svg)

A variant of the inventory sequence,
OEIS [A347738](https://oeis.org/A347738):

~~~spl svg=I oeis=A347738
let b = Map[1 -> 0];
let a = Map { :n |
	(n = 1).if {
		0
	} {
		let m = n - 1;
		let t = (a[n - 1] = 0).if {
			0
		} {
			b[n - 1] + 1
		};
		b[n] := t;
		1:m.sum { :j |
			(a[j] >= t).boole
		}
	}
};
a[1 .. 150].scatterPlot
~~~

![](Help/Image/sum-I.svg)

A symmetric square array,
read by antidiagonals,
given by a summing recurrence,
OEIS [A191898](https://oeis.org/A191898):

~~~spl svg=J oeis=A191898
let t = { :n :k |
	[
		{ n < 1 | { k < 1 } } -> { 0 },
		{ n = 1 | { k = 1 } } -> { 1 },
		{ k > n } -> { t(k, n) },
		{ n > k } -> {
			let m = n.mod(k, 1);
			t(k, m)
		},
		{ true } -> {
			0 - (1 .. n - 1).sum { :i |
				t(n, i)
			}
		}
	].which
};
1:17.antidiagonalArray(t/2)
.catenate.discretePlot
~~~

![](Help/Image/sum-J.svg)

Molien series for three-dimensional group _[2,n]=*22n_,
OEIS [A008728](https://oeis.org/A008728):

~~~spl svg=K oeis=A008728
0:65.collect { :n |
	let m = n + 10;
	0:m.sum { :j |
		(j / 10).floor
	}
}.discretePlot
~~~

![](Help/Image/sum-K.svg)

Where supported `sum` is displayed as Σ.

* * *

See also: +, accumulate, alternatingSum, convergentSeries, injectInto, neumaierSum, pairwiseSum, prefixSum, product, reduce

Guides: Collection Functions

References:
_Mathematica_
[1](https://mathworld.wolfram.com/Total.html)
[2](https://mathworld.wolfram.com/Sum.html)
[3](https://reference.wolfram.com/language/ref/Sum.html)
[4](https://reference.wolfram.com/language/ref/Total.html),
_Mathworks_
[1](https://mathworks.com/help/matlab/ref/sum.html),
_Python_
[1](https://docs.python.org/3/library/functions.html#sum)

Unicode: U+03A3 Σ Greek Capital Letter Sigma

Categories: Math, Operator
