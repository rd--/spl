# factorInteger

- _factorInteger(n)_

Answer the a two column matrix of the prime factors of _n_,
each associated with its exponent.
The answer is sorted by factor.

```
>>> 36.factorInteger
[2 2; 3 2]

>>> (2 ^ 2) * (3 ^ 2)
36

>>> 120.factorInteger
[2 3; 3 1; 5 1]

>>> (2 ^ 3) * (3 ^ 1) * (5 ^ 1)
120

>>> 136.factorInteger
[2 3; 17 1]

>>> 2000.factorInteger
[2 4; 5 3]

>>> 7L.!.factorInteger
[2 4; 3 2; 5 1; 7 1]

>>> 7L.!.factorInteger.product { :f |
>>> 	f[1] ^ f[2]
>>> }
7.!

>>> 20L.!.factorInteger
[
	 2 18;
	 3  8;
	 5  4;
	 7  2;
	11  1;
	13  1;
	17  1;
	19  1
]

>>> 2153693963075557735268352L
>>> .factorInteger
[
	          2 28;
	          3  2;
	          7  1;
	      11491  1;
	11082704099  1
]
```

At `Float` requires _n_ be a small integer:

```
>>> let x = Float(3L ^ 51L);
>>> {
>>> 	x.factorInteger
>>> }.hasError
true

>>> (3L ^ 51L).factorInteger
[[3 51]]
```

Factor prime:

```
>>> 65537.factorInteger
[[65537 1]]
```

A prime power has one prime factor:

```
>>> 25.factorInteger
[[5 2]]
```

At `Integer`:

```
>>> (2L ^ 64L - 1L).factorInteger
[
	3 1;
	5 1;
	17 1;
	257 1;
	641 1;
	65537 1;
	6700417 1
]

>>> 23L.!.factorInteger
[
	2 19; 3 9; 5 4; 7 3; 11 2;
	13 1; 17 1; 19 1; 23 1
]
```

For negative numbers, the item _-1 -> 1_ is included in the list of factors:

```
>>> -120.factorInteger
[-1 1; 2 3; 3 1; 5 1]
```

At `Fraction` the prime factors of the denominator are given with negative exponents.

```
>>> 3/8.factorInteger
[2 -3; 3 1]

>>> 9/8.factorInteger
[2 -3; 3 2]

>>> 225/224.factorInteger
[2 -5; 3 2; 5 2; 7 -1]

>>> 1/25.factorInteger
[[5 -2]]

>>> 135/124.factorInteger
[2 -2; 3 3; 5 1; 31 -1]
```

Every positive integer can be represented as a product of prime factors:

```
>>> 60.factorInteger
[2 2; 3 1; 5 1]
```

A unit factor:

```
>>> -60.factorInteger
[-1 1; 2 2; 3 1; 5 1]
```

Threads over lists:

```
>>> [11 101 1001].factorInteger
[
	11 1:;
	101 1:;
	7 1; 11 1; 13 1
]
```

Use `factorInteger` to test for prime powers:

```
>>> 2401.factorInteger.size = 1
true
```

Use `factorInteger` to find all prime divisors of a number:

```
>>> 2434500.factorInteger.collect(first/1)
[2 3 5 541]
```

The prime factorization of a prime number is itself:

```
>>> 11.factorInteger
[[11 1]]
```

Compute the original number from a factorization:

```
>>> 120.factorInteger
[2 3; 3 1; 5 1]

>>> [2 3; 3 1; 5 1].product { :x |
>>> 	x[1] ^ x[2]
>>> }
120
```

`divisors` gives the list of divisors including prime divisors:

```
>>> 20.divisors.select(isPrime/1)
[2 5]

>>> 20.factorInteger
[2 2; 5 1]
```

`primeNu` gives the number of distinct prime factors:

```
>>> 10.!.factorInteger
[2 8; 3 4; 5 2; 7 1]

>>> 10.!.primeNu
4
```

Coprime numbers have no prime factors in common:

```
>>> 20.isCoprime(39)
true

>>> 20.factorInteger
[2 2; 5 1]

>>> 39.factorInteger
[3 1; 13 1]
```

At zero and negative one and one:

```
>>> 0.factorInteger
[[0 1]]

>>> 1.factorInteger
[[1 1]]

>>> -1.factorInteger
[[-1 1]]
```

Calculate number of divisors:

```
>>> (24.factorInteger.column(2) + 1)
>>> .product
8

>>> 0.divisorSigma(24)
8
```

Numbers that are the product of two distinct primes,
OEIS [A006881](https://oeis.org/A006881):

```
>>> 2:99.select { :n |
>>> 	n.factorInteger.column(2) = [1 1]
>>> }
[
	 6 10 14 15 21 22 26 33 34 35
	38 39 46 51 55 57 58 62 65 69
	74 77 82 85 86 87 91 93 94 95
]
```

Numbers not divisible by _p^p_ for any prime _p_,
OEIS [A048103](https://oeis.org/A048103):

```
>>> 1:33.select { :n |
>>> 	n.factorInteger.collect { :f |
>>> 		f[1] > f[2]
>>> 	}.boole.product > 0
>>> }
[
	 2  3  5  6  7  9 10 11 13 14
	15 17 18 19 21 22 23 25 26 29
	30 31 33
]
```

The inverse of `factorInteger` is `factoredInteger`:

```
>>> 12.factorInteger
[2 2; 3 1]

>>> [2 2; 3 1].factoredInteger
12
```

The number of distinct prime factors,
OEIS [A001221](https://oeis.org/A001221):

~~~spl svg=A oeis=A001221
1:99.functionPlot { :each |
	each.factorInteger.size
}
~~~

![](Help/Image/factorInteger-A.svg)

Primorial inflation of the prime shadow of _n_,
OEIS [A124859](https://oeis.org/A124859):

~~~spl svg=B oeis=A124859
1:50.collect { :n |
	(n = 1).if {
		1
	} {
		factorInteger(n).product { :x |
			let i = x[1].primePi + 1;
			i.prime ^ x[2]
		}
	}
}.scatterPlot
~~~

![](Help/Image/factorInteger-B.svg)

A generalisation of Euler’s totient function,
OEIS [A321029](https://oeis.org/A321029):

~~~spl svg=C oeis=A321029
let f = { :p :e |
	(p < 7).if {
		p ^ (e - 1)
	} {
		(p - 5) * (p ^ (e - 1))
	}
};
2:125.collect { :n |
	n.factorInteger.collect { :x |
		f(x[1], x[2])
	}.product
}.scatterPlot
~~~

![](Help/Image/factorInteger-C.svg)

The arithmetic derivative of _n_,
OEIS [A003415](https://oeis.org/A003415):

~~~spl svg=D oeis=A003415
1:150.collect { :n |
	(n < 2).if {
		0
	} {
		n.factorInteger.sum { :x |
			x[2] / x[1]
		} * n
	}
}.scatterPlot
~~~

![](Help/Image/factorInteger-D.svg)

Completely multiplicative with _a(P(k))=P(k+1)_,
OEIS [A003961](https://oeis.org/A003961):

~~~spl svg=E oeis=A003961
let a = { :n |
	(n = 1).if {
		1
	} {
		n.isPrime.if {
			(n.primePi + 1).prime
		} {
			n.factorInteger.product { :x |
				a(x[1]) ^ x[2]
			}
		}
	}
};
1:100.collect(a/1)
.scatterPlot
~~~

![](Help/Image/factorInteger-E.svg)

Replace even exponents with two and odd exponents with one,
OEIS [A066990](https://oeis.org/A066990):

~~~spl svg=F oeis=A066990
1:72.collect { :n |
	n.factorInteger.product { :x |
		let [a, b] = x;
		a ^ b.isEven.if { 2 } { 1 }
	}
}.stepPlot
~~~

![](Help/Image/factorInteger-F.svg)

The minimal number _m_ such that the symmetric group _Sm_ has an element of order _n_,
OEIS [A008475](https://oeis.org/A008475):

~~~spl svg=G oeis=A008475
2:73.collect { :n |
	n.factorInteger.collect { :f |
		f[1] ^ f[2]
	}.sum
}.discretePlot
~~~

![](Help/Image/factorInteger-G.svg)

The two-adic valuation of the Hardy-Ramanujan integers,
OEIS [A051282](https://oeis.org/A051282):

~~~spl svg=H oeis=A051282
let m = 4000;
let a = [1];
let l = [];
2.toDo(m) { :n |
	let e = n.factorInteger.column(2).sort!;
	l.includes(e).ifFalse {
		l.add!(e);
		a.add!(n)
	}
};
(2 .. a.size).collect { :n |
	a[n].factorInteger[1][2]
}.discretePlot
~~~

![](Help/Image/factorInteger-H.svg)

The two-adic valuation of the Hardy-Ramanujan integers,
further terms,
OEIS [A051282](https://oeis.org/A051282):

~~~spl svg=I oeis=A051282
OeisEntry('A051282').fetch.then { :e |
	e.bFileSequence
	.first(300)
	.scatterPlot
}
~~~

![](Help/Image/factorInteger-I.svg)

The number of triangular numbers modulo _n_,
OEIS [A117484](https://oeis.org/A117484):

~~~spl svg=J oeis=A117484
1:175.collect { :n |
	n.factorInteger.product { :f |
		let [p, e] = f;
		(p = 2).if {
			2 ^ e
		} {
			let q = (2 * p + 2);
			(p ^ (e + 1) // q) + 1
		}
	}
}.scatterPlot
~~~

![](Help/Image/factorInteger-J.svg)

Dirichlet inverse of the gcd-sum function,
OEIS [A101035](https://oeis.org/A101035):

~~~spl svg=K oeis=A101035
2:72.collect { :n |
	n.factorInteger.collect { :f |
		let [p, e] = f;
		(e = 1).if {
			1 - (2 * p)
		} {
			(p - 1) ^ 2
		}
	}.product
}.discretePlot
~~~

![](Help/Image/factorInteger-K.svg)

Product of the sums of the prime and exponent of the factors of _n_,
OEIS [A008473](https://oeis.org/A008473):

~~~spl svg=L oeis=A008473
2:200.collect { :n |
	n.factorInteger
	.collect(sum/1)
	.product
}.scatterPlot
~~~

![](Help/Image/factorInteger-L.svg)

Mosaic numbers,
OEIS [A000026](https://oeis.org/A000026):

~~~spl svg=M oeis=A000026
1:75.collect { :n |
	n.factorInteger.catenate.product
}.discretePlot
~~~

![](Help/Image/factorInteger-M.svg)

Characteristic function for
numbers not divisible by _p^p_ for any prime _p_,
OEIS [A359550](https://oeis.org/A359550):

~~~spl svg=N oeis=A359550
2:85.collect { :n |
	n.factorInteger.collect { :f |
		f[1] > f[2]
	}.boole.product > 0
}.boole.discretePlot
~~~

![](Help/Image/factorInteger-N.svg)

Number of ways of writing _n_ as a sum of at most two nonzero squares where order matters,
OEIS [A002654](https://oeis.org/A002654):

~~~spl svg=O oeis=A002654
2:105.collect { :n |
	n.factorInteger.collect { :f |
		let [p, e] = f;
		(p = 2).if {
			1
		} {
			(p % 4 = 1).if {
				e + 1
			} {
				(e + 1) % 2
			}
		}
	}.product
}.discretePlot
~~~

![](Help/Image/factorInteger-O.svg)

Self-inverse permutation of the positive integers,
OEIS [A122111](https://oeis.org/A122111):

~~~spl svg=P oeis=A122111 permutation
1:275.collect { :n |
	let p = n.factorInteger.collect { :f |
		List(f[2], f[1].primePi)
	}.catenate;
	let m = p.max;
	1:m.product { :i |
		p.sum { :j |
			(j >= i).boole
		}.prime.L
	}
}.scatterPlot.log
~~~

![](Help/Image/factorInteger-P.svg)

Shift prime exponents to the previous prime or to `one`,
OEIS [A064989](https://oeis.org/A064989):

~~~spl svg=Q oeis=A064989
1:85.collect { :n |
	n.factorInteger.product { :f |
		(f[1] <= 2).if {
			1
		} {
			f[1].previousPrime ^ f[2]
		}
	}
}.discretePlot
~~~

![](Help/Image/factorInteger-Q.svg)

Number of digits in the prime factorization of _n_,
OEIS [A050252](https://oeis.org/A050252):

~~~spl svg=R oeis=A050252
2:102.collect { :n |
	n.factorInteger
	.catenate.select { :x |
		x > 1
	}.sum(integerLength/1)
}.scatterPlot
~~~

![](Help/Image/factorInteger-R.svg)

* * *

See also: divisors, factoredInteger, isPrime, isPrimeFactorization, primeExponents, primeFactorization, primeFactors, primeSignature, product

Guides: Integer Functions, Prime Number Functions

References:
_J_
[1](https://code.jsoftware.com/wiki/Vocabulary/pco#dyadic),
_Mathematica_
[1](https://mathworld.wolfram.com/PrimeFactorization.html)
[2](https://reference.wolfram.com/language/ref/FactorInteger.html),
_Mathworks_
[1](https://mathworks.com/help/matlab/ref/factor.html),
_OEIS_
[1](https://oeis.org/A006881)
[2](https://oeis.org/A124859)
[3](https://oeis.org/A321029),
_Python_
[1](https://docs.sympy.org/latest/modules/ntheory.html#sympy.ntheory.factor_.factorint),
_W_
[1](https://en.wikipedia.org/wiki/Integer_factorization)
