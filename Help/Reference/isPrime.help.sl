# isPrime

- _isPrime(n)_

Determine if the integer _n_ is prime.

```
>>> 23.isPrime
true

>>> (11.factorial + 1).isPrime
true

>>> -23.isPrime
false
```

At `EisensteinInteger` answers `isEisensteinPrime`:

```
>>> EisensteinInteger(3, 4).isPrime
true
```

Primes up to one hundred,
OEIS [A000040](https://oeis.org/A000040):

```
>>> 1:99.select(isPrime/1)
[
	 2  3  5  7 11 13 17 19 23 29
	31 37 41 43 47 53 59 61 67 71
	73 79 83 89 97
]
```

Non-primes up to thirty,
OEIS [A018252](https://oeis.org/A018252):

```
>>> 1:30.reject(isPrime/1)
[
	 1  4  6  8  9 10 12 14 15 16
	18 20 21 22 24 25 26 27 28 30
]
```

Number of primes up to one-thousand:

```
>>> 1:999.select(isPrime/1).size
168
```

Select primes between _1-131_ and between _827-999_,
OEIS [A000040](https://oeis.org/A000040):

```
>>> (1 .. 131).select(isPrime/1)
[
	  2   3   5   7  11
	 13  17  19  23  29
	 31  37  41  43  47
	 53  59  61  67  71
	 73  79  83  89  97
	101 103 107 109 113
	127 131
]

>>> (827 .. 999).select(isPrime/1)
[
	827 829 839 853 857
	859 863 877 881 883
	887 907 911 919 929
	937 941 947 953 967
	971 977 983 991 997
]
```

Number of primes up to ten-thousand:

```
>>> 1:9999.count(isPrime/1)
1229
```

Test for large integers:

```
>>> 3L.isPrime
true

>>> (10L ^ 3000L + 1L).isPrime
false
```

Threads over lists:

```
>>> 1:6.isPrime
[false true true false true false]

>>> [2 3 0 6 10].isPrime.boole
[1 1 0 0 0]
```

Non-integers are not prime,
an error is reported:

```
>>> { 2.5.isPrime }.hasError
true
```

Characteristic function of prime numbers,
OEIS [A010051](https://oeis.org/A010051):

```
>>> 1:24.isPrime.boole
[
	0 1 1 0 1 0 1 0 0 0
	1 0 1 0 0 0 1 0 1 0
	0 0 1 0
]
```

Recognize Fermat primes, prime numbers of the form _2 ^ 2 ^ n + 1_:

```
>>> (2L ^ (2L ^ 3L) + 1L).isPrime
true
```

The number _2 ^ 2 ^ 7 + 1_ is not a Fermat prime, & requires _millerRabinPrimalityTest_:

```
>>> let n = (2L ^ (2L ^ 7L) + 1L);
>>> n.millerRabinPrimalityTest(10L)
false
```

Recognize Wieferich primes, prime numbers _p_ such that _p^2_ divides _2^(p-1)-1_:

```
>>> let f = { :n |
>>> 	n.isPrime & {
>>> 		let a = 2L ^ (n - 1L) - 1L;
>>> 		let b = n ^ 2L;
>>> 		a % b = 0L
>>> 	}
>>> };
>>> (1L .. 9999L).select(f/1)
[1093, 3511]
```

Find lesser of twin primes,
OEIS [A001359](https://oeis.org/A001359):

```
>>> 1:65.prime.select { :n |
>>> 	(n + 2).isPrime
>>> }
[
	  3   5  11  17  29
	 41  59  71 101 107
	137 149 179 191 197
	227 239 269 281 311
]

>>> 1:107.select { :i |
>>> 	i.isPrime & {
>>> 		i.nextPrime = (i + 2)
>>> 	}
>>> }
[3 5 11 17 29 41 59 71 101 107]
```

At `zero` and `one`:

```
>>> [0 1].isPrime
[false false]
```

Eulers prime-generating polynomial,
OEIS [A005846](https://oeis.org/A005846):

```
>>> let e = 0:23.collect { :n |
>>> 	(n ^ 2) + n + 41
>>> };
>>> (e.allSatisfy(isPrime/1), e)
(
	true,
	[
		 41  43  47  53  61
		 71  83  97 113 131
		151 173 197 223 251
		281 313 347 383 421
		461 503 547 593
	]
)
```

Safe primes,
OEIS [A005385](https://oeis.org/A005385):

```
>>> 2:400.prime.select { :p |
>>> 	((p - 1) / 2).isPrime
>>> }
[
	   5    7   11   23   47
	  59   83  107  167  179
	 227  263  347  359  383
	 467  479  503  563  587
	 719  839  863  887  983
	1019 1187 1283 1307 1319
	1367 1439 1487 1523 1619
	1823 1907 2027 2039 2063
	2099 2207 2447 2459 2579
]
```

Sophie Germain primes,
OEIS [A005384](https://oeis.org/A005384):

```
>>> 1:200.prime.select { :p |
>>> 	((2 * p) + 1).isPrime
>>> }
[
	   2    3    5   11   23
	  29   41   53   83   89
	 113  131  173  179  191
	 233  239  251  281  293
	 359  419  431  443  491
	 509  593  641  653  659
	 683  719  743  761  809
	 911  953 1013 1019 1031
	1049 1103 1223
]
```

Primes _p_ where _1/p_ has a decimal period of _p-1_,
the maximum-possible cycle length,
OEIS [A000353](https://oeis.org/A000353):

```
>>> 1:900.prime.select { :p |
>>> 	[7 19 23].includes(p % 40) & {
>>> 		((p - 1) / 2).isPrime
>>> 	}
>>> }
[
	   7   23   47   59  167
	 179  263  383  503  863
	 887  983 1019 1367 1487
	1619 1823 2063 2099 2207
	2447 2459 2579 2819 2903
	3023 3167 3623 3779 3863
	4007 4127 4139 4259 4703
	5087 5099 5807 5927 5939
	6047 6659 6779 6899 6983
]

>>> 1/47.decimalPeriod
46

>>> 1/383.decimalPeriod
382
```

The de Polignac numbers,
OEIS [A006285](https://oeis.org/A006285):

```
>>> (5, 7 .. 701).select { :n |
>>> 	let m = 2 ^ (1 .. n.log(2).floor);
>>> 	(n - m).isPrime.allFalse
>>> }
[127 149 251 331 337 373 509 599 701]
```

Numbers _k_ such that _k^2+k-1_ is prime,
OEIS [A045546](https://oeis.org/A045546):

```
>>> 1:45.select { :n |
>>> 	(n.square + n - 1).isPrime
>>> }
[
	 2  3  4  5  6  8  9 10 11 13
	15 16 19 20 21 24 26 28 30 31
	35 38 39 41 44 45
]
```

Primes of the form _3n-1_,
OEIS [A003627](https://oeis.org/A003627):

```
>>> -1:89:3.select(isPrime/1)
[2 5 11 17 23 29 41 47 53 59 71 83 89]
```

The fifteen supersingular primes,
primes dividing order of Monster simple group,
OEIS [A002267](https://oeis.org/A002267):

```
>>> let p = Integer[
>>> 	2  3  5  7 11 13 17 19 23 29
>>> 	31 41 47 59 71
>>> ];
>>> (p.allSatisfy(isPrime/1), p.product)
(true, 1618964990108856390L)
```

Primes of form _k^2+k+1_,
OEIS [A002383](https://oeis.org/A002383):

```
>>> 1:23.collect { :n |
>>> 	n ^ 2 + n + 1
>>> }.select(isPrime/1)
[3 7 13 31 43 73 157 211 241 307 421 463]
```

Primes of the form _x^2+3y^2_,
OEIS [A007645](https://oeis.org/A007645):

```
>>> 1:27.prime.select { :n |
>>> 	n % 3 = 1
>>> }
[7 13 19 31 37 43 61 67 73 79 97 103]
```

Primes of the form _6k-1_,
OEIS [A007528](https://oeis.org/A007528):

```
>>> (6 * 1:17 - 1).select(isPrime/1)
[5 11 17 23 29 41 47 53 59 71 83 89 101]
```

Numbers _k_ such that _3k+2_ is prime,
OEIS [A024893](https://oeis.org/A024893):

```
>>> 0:40.select { :n |
>>> 	(3 * n + 2).isPrime
>>> }
[0 1 3 5 7 9 13 15 17 19 23 27 29 33 35 37]
```

Numbers _n_ such that _3n-2_ is prime,
OEIS [A087370](https://oeis.org/A087370):

```
>>> 0:37.select { :n |
>>> 	(3 * n - 1).isPrime
>>> }
[1 2 4 6 8 10 14 16 18 20 24 28 30 34 36]
```

Numbers _n_ such that _3n+5_ is prime,
OEIS [A088879](https://oeis.org/A088879):

```
>>> -1:37.select { :n |
>>> 	(3 * n + 5).isPrime
>>> }
[-1 0 2 4 6 8 12 14 16 18 22 26 28 32 34 36]
```

Numbers _m_ such that the _m_-th prime is of the form _3k-1_,
OEIS [A091177](https://oeis.org/A091177):

```
>>> (0:120:3 - 1).select(isPrime/1).primePi
[1 3 5 7 9 10 13 15 16 17 20 23 24 26 28 30]
```

The product of primes _p_ such that _p+1_ divides _n_,
OEIS [A322702](https://oeis.org/A322702):

```
>>> 1:23.collect { :n |
>>> 	n.divisors.product { :d |
>>> 		(d - 1).isPrime.if {
>>> 			d - 1
>>> 		} {
>>> 			1
>>> 		}
>>> 	}
>>> }
[
	1 1 2 3 1 10 1 21 2 1
	1 330 1 13 2 21 1 170 1 57
	2 1 1
]
```

Primes up to one-thousand,
OEIS [A000040](https://oeis.org/A000040):

~~~spl svg=A oeis=A000040
1:999.select(isPrime/1).linePlot
~~~

![](Help/Image/isPrime-A.svg)

_a(n+1)_ tells the number of earlier terms _a(k)_ where _a(k)+n_ is a prime,
OEIS [A114897](https://oeis.org/A114897):

~~~spl svg=B oeis=A114897
let a/1 = { :n |
	(n = 1L).if {
		1L
	} {
		let k = 1L;
		let c = 0L;
		{
			k < n
		}.whileTrue {
			let m = a(k) + n - 1L;
			m.isPrime.ifTrue {
				c := c + 1L
			};
			k := k + 1L
		};
		c
	}
}.memoize(true);
1L:150L.collect(a/1)
.scatterPlot
~~~

![](Help/Image/isPrime-B.svg)

Riesel problem,
OEIS [A038699](https://oeis.org/A038699):

~~~spl svg=C oeis=A038699
1:99.collect { :n |
	let m = 0;
	let x = nil;
	{
		x := n * (2 ^ m) - 1;
		x.isPrime
	}.whileFalse {
		m := m + 1
	};
	x
}.scatterPlot.log
~~~

![](Help/Image/isPrime-C.svg)

_a(n)_ is the smallest positive integer not already in the sequence such that _a(n)+a(n-1)_ is prime,
OEIS [A055265](https://oeis.org/A055265):

~~~spl svg=D oeis=A055265
let m = 130;
let a = [1];
m.timesRepeat {
	let i = a.last;
	let j = 0;
	{
		j := j + 1
	}.doWhileFalse {
		(i + j).isPrime & {
			a.includes(j).not
		}
	};
	a.add!(j)
};
a.scatterPlot
~~~

![](Help/Image/isPrime-D.svg)

Characteristic function of prime numbers,
OEIS [A010051](https://oeis.org/A010051):

~~~spl svg=E oeis=A010051
1:100.isPrime.boole.discretePlot
~~~

![](Help/Image/isPrime-E.svg)

Zero unless _n_ is a non-prime, in which case plot index,
OEIS [A239968](https://oeis.org/A239968):

~~~spl svg=F oeis=A239968
let k = 0;
1:100.collect { :n |
	n.isPrime.if {
		0
	} {
		k := k + 1;
		k
	}
}.discretePlot
~~~

![](Help/Image/isPrime-F.svg)

Largest prime _≤n_ in any decomposition of _2n_ into a sum of two odd primes,
OEIS [A002374](https://oeis.org/A002374):

~~~spl svg=G oeis=A002374
3:150.collect { :n |
	let k = 0;
	{
		k < n & {
			(n - k).isPrime.not | {
				(n + k).isPrime.not
			}
		}
	}.whileTrue {
		k := k + 1
	};
	(k = n).if {
		n + 1
	} {
		n - k
	}
}.scatterPlot
~~~

![](Help/Image/isPrime-G.svg)

Characteristic function of primes multiplied by _n_,
OEIS [A061397](https://oeis.org/A061397):

~~~spl svg=H oeis=A061397
1:99.collect { :n |
	n * n.isPrime.boole
}.discretePlot
~~~

![](Help/Image/isPrime-H.svg)

Sum of primes _≤n_,
OEIS [A034387](https://oeis.org/A034387):

~~~spl svg=I oeis=A034387
1:250.collect { :n |
	n * n.isPrime.boole
}.prefixSum.stepPlot
~~~

![](Help/Image/isPrime-I.svg)

Triangle where row _n_ is `one` if _n_ is prime,
`zero` otherwise,
OEIS [A143536](https://oeis.org/A143536):

~~~spl svg=J oeis=A143536
1:13.triangularArray { :n :k |
	n.isPrime.boole
}.catenate.discretePlot
~~~

![](Help/Image/isPrime-J.svg)

Triangle where row _n_ is `one` if _n_ is prime,
`zero` otherwise,
OEIS [A143536](https://oeis.org/A143536):

~~~spl svg=K oeis=A143536
1:13.triangularArray { :n :k |
	n.isPrime.boole
}.triangularArrayPlot
~~~

![](Help/Image/isPrime-K.svg)

Number of ways to write _n=x+y_ _6x-1_, _6x+1_, _6y+1_ and _6y+5_ all prime,
OEIS [A187757](https://oeis.org/A187757):

~~~spl svg=L oeis=A187757
1:250.collect { :n |
	let m = n - 1;
	1:m.sum { :k |
		[
			6 * k - 1,
			6 * k + 1,
			6 * (n - k) + 1,
			6 * (n - k) + 5
		].allSatisfy(isPrime/1).boole
	}
}.scatterPlot
~~~

![](Help/Image/isPrime-L.svg)

Number of ways to write the _n_-th odd number in the form _p+2^x+11*2^y_,
with _p_ a prime congruent to five modulo six,
OEIS [A157242](https://oeis.org/A157242):

~~~spl svg=M oeis=A157242
1L:150L.collect { :n |
	let a = (2L * n) - 1L;
	let b = (a / 11L).log2;
	Range(1L, b, 1L).sum { :x |
		let c = a - (11L * (2L ^ x));
		let d = 2L.max(c).log2;
		Range(1L, c, 1L).sum { :y |
			let e = c - (2L ^ y);
			(
				e > 1L & {
					e % 6L = 5L & {
						e.isPrime
					}
				}
			).boole
		}
	}
}.scatterPlot
~~~

![](Help/Image/isPrime-M.svg)

Triangle telling if the `gcd` of _n_ and _k_ is prime,
OEIS [A122414](https://oeis.org/A122414):

~~~spl svg=N oeis=A122414
1:14.triangularArray { :n :k |
	n.gcd(k).isPrime.boole
}.catenate.discretePlot
~~~

![](Help/Image/isPrime-N.svg)

* * *

See also: isComposite, isEisensteinPrime, isGaussianPrime, isPrimePower, isPrimeTrialDivision, isSemiprime, isSternPrime, millerRabinPrimalityTest, nextPrime, prime, primesList

Guides: Integer Functions, Mathematical Functions, Prime Number Functions

References:
_J_
[1](https://code.jsoftware.com/wiki/Vocabulary/pco#dyadic),
_Maple_
[1](https://www.maplesoft.com/support/help/Maple/view.aspx?path=isprime),
_Mathematica_
[1](https://mathworld.wolfram.com/Primes.html)
[2](https://reference.wolfram.com/language/ref/PrimeQ.html),
_Mathworks_
[1](https://mathworks.com/help/matlab/ref/isprime.html),
_OEIS_
[1](https://oeis.org/A005846)
[2](https://oeis.org/A005385)
[3](https://oeis.org/A005384)
[4](https://oeis.org/A000353)
[5](https://oeis.org/A006285)
[6](https://oeis.org/A010051)
[7](https://oeis.org/A114897),
_Python_
[1](https://docs.sympy.org/latest/modules/ntheory.html#sympy.ntheory.primetest.isprime),
_W_
[1](https://en.wikipedia.org/wiki/Primality_test)
[2](https://en.wikipedia.org/wiki/Safe_and_Sophie_Germain_primes)

Categories: Arithmetic
