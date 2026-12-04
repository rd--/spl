# factorial

- _factorial(n)_

The `product` of the integers from `one` up to _n_.

```
>>> 5L.factorial
120L

>>> [1L .. 5L].product
120L

>>> 9L.factorial
1L:9L.product

>>> 18L.factorial
6402373705728000L

>>> 23L.factorial
25852016738884976640000L

>>> 25L.factorial
15_511_210_043_330_985_984_000_000L
```

Evaluate at real values,
c.f. `gamma` at `Float`:

```
>>> 1.5.factorial
1.32934

>>> 5.0.factorial
120.0

>>> (5.0 + 1.0).gamma
120.0

>>> (23.0 + 1.0).gamma
2.5852016739E+22
```

At `Integer`,
always answers an `Integer`:

```
>>> 5L.factorial
120L

>>> 23L.factorial
25852016738884976640000L
```

A large factorial:

```
>> 52L.!
80658175170943878571660
63685640376697528950544
0883277824000000000000L
```

The factorial numbers,
threads over lists,
OEIS [A000142](https://oeis.org/A000142):

```
>>> 1L:10L.factorial
[
	1 2 6 24 120
	720 5_040 40_320
	362_880 3_628_800
]
```

Twice the factorial numbers,
OEIS [A052849](https://oeis.org/A052849):

```
>>> 1L:9L.! * 2L
[2 4 12 48 240 1440 10080 80640 725760]
```

The factorial numbers with trailing zeroes omitted,
OEIS [A004154](https://oeis.org/A004154):

```
>>> let n = 0L:10L.!;
>>> n // (10L ^ n.integerExponent(10L))
[1 1 2 6 24 12 72 504 4032 36288 36288]
```

The number of digits in _n!_,
OEIS [A034886](https://oeis.org/A034886):

```
>>> 0L:20L.!.collect(integerLength/1)
[
	1 1 1 1 2 3 3 4 5 6
	7 8 9 10 11 13 14 15 16 18
	19
]
```

Leading digit of _n!_,
OEIS [A008905](https://oeis.org/A008905):

```
>>> 0L:20L.!.leadingDigit(10L)
[
	1 1 2 6 2 1 7 5 4 3
	3 3 4 6 8 1 2 3 6 1
	2
]
```

Number of permutations of 6 elements:

```
>>> [1L .. 6L].permutations.size
720

>>> 6L.factorial
720
```

Exact `Integer` and inexact `Float` results for 30! and 47!:

```
>>> 30L.factorial
265252859812191058636308480000000L

>>> 30.0.!
2.652528598E32

>>> Float(30L.factorial)
2.652528598E32

>>> (30.0 + 1.0).gamma
2.652528598E32

>> 47L.factorial
258623241511168
180642964355153
611979969197632
389120000000000L

>>> Float(47L.factorial)
2.5862324151116818E+59

>>> (47.0 + 1.0).gamma
2.586232415E+59
```

Notable limits, the largest factorials that can fit into a specified type

- 12!: 32-bit integer
- 18!: 53-bit integer
- 20!: 64-bit integer.
- 170!: 64-bit double.

```
>>> 12L.factorial.log2.floor
28L

>>> 18L.factorial.log2.floor
52L

>>> 20L.factorial.log2.floor
61L
```

At `Float` factorial is accurate to 15 digits:

```
>>> 23L.factorial
25852016738884976640000L

>>> Float(23L.factorial)
2.585201673888498E+22
```

Factorial of matrix elements:

```
>>> [0L 1L 2L; 3L 4L 5L].factorial
[
	1   1   2;
	6  24 120
]
```

At `zero`:

```
>>> 0L.factorial
1
```

Calculate the third to twelfth terms of OEIS [A000435](https://oeis.org/A000435):

```
>>> 3L:12L.collect { :n |
>>> 	(n - 1L).factorial
>>> 	*
>>> 	[0L .. n - 2L].collect { :k |
>>> 		n ^ k / k.factorial
>>> 	}.sum
>>> }
[
	8 78 944 13800 237432
	4708144 105822432 2660215680
	73983185000 2255828154624
]
```

The reciprocals of factorials produce a convergent series for `e`:

```
>>> 0L:17L.!./.sum
1.e
```

Relation to `gamma`:

```
>>> let x = 13L;
>>> let y = 13.0 + 1.0;
>>> (x.factorial, y.gamma)
(6227020800L, 6227020800.0)
```

Robbins numbers,
OEIS [A005130](https://oeis.org/A005130):

```
>>> 1L:17L.collect { :n |
>>> 	let m = n - 1L;
>>> 	let p = 0L:m.product { :k |
>>> 		let a = (3L * k + 1L).factorial;
>>> 		let b = (n + k).factorial;
>>> 		a / b
>>> 	};
>>> 	p
>>> }.L
[
	1
	2
	7
	42
	429
	7436
	218348
	10850216
	911835460
	129534272700
	31095744852375
	12611311859677500L
	8639383518297652500L
	9995541355448167482000L
	19529076234661277104897200L
	64427185703425689356896743840L
	358869201916137601447486156417296L
]
```

Irregular triangular array of Motzkin polynomial coefficients,
OEIS [A055151](https://oeis.org/A055151):

```
>>> 0L:9L.triangularArray { :n :k |
>>> 	(k < 0L | { 2L * k > n }).if {
>>> 		nil
>>> 	} {
>>> 		let a = n - (2L * k);
>>> 		n.! // (a.! * k.! * (k + 1L).!)
>>> 	}
>>> }.deleteMissing(2L)
[
	1;
	1;
	1  1;
	1  3;
	1  6   2;
	1 10  10;
	1 15  30   5;
	1 21  70  35;
	1 28 140 140  14;
	1 36 252 420 126
]
```

Count partitions into lists of lists,
OEIS [A002866](https://oeis.org/A002866):

```
>>> 1L:8L.collect { :n |
>>> 	2L ^ (n - 1L) * n.!
>>> }
[1 4 24 192 1920 23040 322560 5160960]
```

Least factorial multiple of _n_,
OEIS [A092495](https://oeis.org/A092495):

```
>>> let f = 1L:30L.!;
>>> 1L:28L.collect { :n |
>>> 	f.detect { :x |
>>> 		x.divisible(n)
>>> 	}
>>> }
[
	1 2 6 24 120 6 5040 24 720 120
	39916800 24 6227020800 5040 120
	720 355687428096000L 720
	121645100408832000L 120 5040
	39916800 25852016738884976640000L
	24 3628800 6227020800 362880 5040
]
```

_n*n!+1=(n+1)!-n!+1_,
OEIS [A188914](https://oeis.org/A188914):

```
>>> 0L:8L.collect { :n | (n * n.!) + 1L }
[1 2 5 19 97 601 4321 35281 322561]

>>> 0L:8L.collect { :n | (n + 1L).! - n.! + 1L }
[1 2 5 19 97 601 4321 35281 322561]
```

Primes of the form _n!-(n-1)!+1_,
OEIS [A049984](https://oeis.org/A049984):

```
>>> 0:13.collect { :n | (n * n.!) + 1 }
>>> .select(isPrime/1)
[2 5 19 97 601 35281 5748019201]
```

Left factorials,
OEIS [A003422](https://oeis.org/A003422):

```
>>> 0:9.!.prefixSum
[1 2 4 10 34 154 874 5914 46234 409114]
```

Number of connected permutations,
also called indecomposable permutations or irreducible permutations,
OEIS [A003319](https://oeis.org/A003319):

```
>>> let a = { :n |
>>> 	let m = n - 1;
>>> 	n.! - 1:m.sum { :k |
>>> 		k.! * a(n - k)
>>> 	}
>>> };
>>> 1:12.collect(a/1)
[
	1 1 3 13 71 461 3447 29093 273343
	2829325 31998903 392743957
]
```

Conjectured prime generating function,
[A257886](https://oeis.org/A257886):

```
>>> 1:17.collect { :n |
>>> 	let m = 2 * (n / 2).floor.!;
>>> 	let c = (n.! / m).floor;
>>> 	c.nextPrime - c
>>> }
[2 1 2 1 1 1 1 13 1 1 29 1 1 37 29 17 31]
```

_n!^2_,
OEIS [A001044](https://oeis.org/A001044):

```
>>> 0:7.! ^ 2
[1 1 4 36 576 14400 518400 25401600]
```

A factorial sequence related to the Hausdorff power moment problem,
OEIS [A394642](https://oeis.org/A394642):

```
>>> let n = 0L:8;
>>> (7 * n).! /  (n.! * (((2 * n).!) ^ 3L))
[
	1
	630
	3153150
	22813670880
	193806353490750
	1802031190366286880L
	17755578493589035663200L
	182158430416168427065152000L
	1925260201766867818810402194750L
]
```

Lah numbers,
OEIS [A001286](https://oeis.org/A001286):

```
>>> let n = 2:9;
>>> (n - 1) * n.! / 2
[1 6 36 240 1800 15120 141120 1451520]
```

_n×n!_,
OEIS [A001563](https://oeis.org/A001563):

```
>>> let n = 0:9;
>>> n * n.!
[0 1 4 18 96 600 4320 35280 322560 3265920]
```

Superfactorials,
OEIS [A000178](https://oeis.org/A000178):

```
>>> *.foldList(1, 1:6.!)
[1 1 2 12 288 34560 24883200]
```

_(2n+1)n!_,
OEIS [A007680](https://oeis.org/A007680):

```
>>> let n = 0:9;
>>> (2 * n + 1) * n.factorial
[1 3 10 42 216 1320 9360 75600 685440 6894720]
```

A generalized Riordan array,
OEIS [A247500](https://oeis.org/A247500):

```
>>> 0:6.triangularArray { :n :k |
>>> 	n.!
>>> 	/ k.!
>>> 	* binomial(n + 2, k + 1)
>>> 	/ (n + 2)
>>> }
[
	1;
	1 1;
	2 3 1;
	6 12 6 1;
	24 60 40 10 1;
	120 360 300 100 15 1;
	720 2520 2520 1050 210 21 1
]
```

The [Kempner_function](https://en.wikipedia.org/wiki/Kempner_function),
also sometimes called the Smarandache function or Kempner numbers,
the smallest positive integer _m_ such that _n_ divides _m!_,
OEIS [A002034](https://oeis.org/A002034):

~~~spl svg=A oeis=A002034
1L:100L.collect { :n |
	let m = 1L;
	{
		m.!.divisible(n)
	}.whileFalse {
		m := m + 1L
	};
	m
}.stepPlot
~~~

![](Help/Image/factorial-A.svg)

Leading digit of _n!_,
OEIS [A008905](https://oeis.org/A008905):

~~~spl svg=B oeis=A008905
let n = 0L:85L.!;
(n // (10L ^ n.log10.floor))
.discretePlot
~~~

![](Help/Image/factorial-B.svg)

The factorial numbers with trailing zeroes omitted,
OEIS [A004154](https://oeis.org/A004154):

~~~spl svg=C oeis=A004154
let n = 0L:65L.!;
let a = n / (10L ^ n.integerExponent(10L));
a.scatterPlot.log
~~~

![](Help/Image/factorial-C.svg)

* * *

See also: !, binomial, doubleFactorial, factorialOrGamma, factorialPower, gamma, pochhammer, subfactorial

Guides: Combinatorial Functions, Integer Sequence Functions

References:
_Apl_
[1](https://aplwiki.com/wiki/Factorial),
_J_
[1](https://code.jsoftware.com/wiki/Vocabulary/bang),
_Mathematica_
[1](https://mathworld.wolfram.com/Factorial.html)
[2](https://reference.wolfram.com/language/ref/Factorial.html),
_Mathworks_
[1](https://mathworks.com/help/matlab/ref/factorial.html),
_OEIS_
[1](https://oeis.org/A000142)
[2](https://oeis.org/A000435)
[3](https://oeis.org/A005130)
[4](https://oeis.org/A055151),
_Smalltalk_
5.6.5.11,
_W_
[1](https://en.wikipedia.org/wiki/Factorial)
