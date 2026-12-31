# fibonacci

- _fibonacci(n, x=1)_

Answer the generalised Fibonacci number _F𐞪(n)_,
where _n_ may be any real number.
Where _n_ is an integer answers _F(n)_.

The eighth Fibonacci number:

```
>>> 8L.fibonacci
21L
```

With _x=2_:

```
>>> 8.0.fibonacci(2.0)
408.0
```

At integer values:

```
>>> 3.fibonacci
2

>>> 3.0.fibonacci(2.0)
5.0
```

At non-integer real values:

```
>>> 15/17.fibonacci
0.95652

>>> (15.0 / 17.0).fibonacci(2.0)
0.92096

>>> 5.8.fibonacci
7.26639

>>> 5.8.fibonacci(3.0)
283.483
```

Value at `zero`:

```
>>> 1.0.fibonacci(0.0)
1.0

>>> 0.0.fibonacci
0.0

>>> 0L.fibonacci
0L
```

At negative `one`:

```
>>> -1.0.fibonacci
1.0

>>> -1.0.fibonacci(1.0)
1.0
```

Values at fixed points:

```
>>> (0.0 .. 9.0).collect { :x |
>>> 	fibonacci(3.0, x)
>>> }
[1 2 5 10 17 26 37 50 65 82]
```

The last Fibonacci that can be correctly represented as a `Float`,
and the first that requires being represented as a `Integer`:

```
>>> 78L.fibonacci
8_944_394_323_791_464L

>>> 79L.fibonacci
14_472_334_024_676_221L
```

The one-hundredth Fibonacci number:

```
>>> 100L.fibonacci
354_224_848_179_261_915_075L
```

Threads over lists,
first few terms,
OEIS [A000045](https://oeis.org/A000045)
and OEIS [A000071](https://oeis.org/A000071):

```
>>> 1:20.fibonacci
[
	1 1 2 3 5
	8 13 21 34 55
	89 144 233 377 610
	987 1597 2584 4181 6765
]

>>> 1:13.fibonacci - 1
[0 0 1 2 4 7 12 20 33 54 88 143 232]
```

Odd terms from _-1_:

```
>>> [-1L, 1L .. 13L].fibonacci
[1.0 1L 2L 5L 13L 34L 89L 233L]
```

Non-Fibonacci numbers,
OEIS [A001690](https://oeis.org/A001690):

```
>>> let n = 8;
>>> [1 .. n.fibonacci].complement(
>>> 	[1 .. n].fibonacci
>>> )
[4 6 7 9 10 11 12 14 15 16 17 18 19 20]
```

Fibonomial coefficients,
OEIS [A010048](https://oeis.org/A010048):

```
>>> 0:7.triangularArray { :n :k |
>>> 	1:k.collect { :j |
>>> 		(n + j - k).fibonacci
>>> 		/
>>> 		j.fibonacci
>>> 	}.product
>>> }
[
	1  1;
	1  1   1;
	1  2   2   1;
	1  3   6   3   1;
	1  5  15  15   5   1;
	1  8  40  60  40   8   1;
	1 13 104 260 260 104  13   1
]
```

The sequence of _F(n)%m_ is periodic with respect to _n_ for a fixed natural number _m_:

```
>>> 0:15.collect { :n |
>>> 	let m = n + 16;
>>> 	(m.fibonacci - n.fibonacci) % 7
>>> }
[0] # 16
```

With _x=2_ answers the Pell numbers,
OEIS [A000129](https://oeis.org/A000129):

```
>>> (0.0 .. 15.0).collect { :n |
>>> 	fibonacci(n, 2.0)
>>> }
[
	     0    1     2     5    12
	    29   70   169   408   985
	  2378 5741 13860 33461 80782
	195025
]
```

With _x=3_,
OEIS [A006190](https://oeis.org/A006190):

```
>>> (0.0 .. 13.0).collect { :n |
>>> 	fibonacci(n, 3.0)
>>> }
[
	    0      1      3      10      33
	  109    360   1189    3927   12970
	42837 141481 467280 1543321
]
```

With _x=4_,
OEIS [A001076](https://oeis.org/A001076):

```
>>> (0.0 .. 13.0).collect { :n |
>>> 	fibonacci(n, 4.0)
>>> }
[
	     0       1       4       17    72
	   305    1292    5473    23184 98209
	416020 1762289 7465176 31622993
]
```

With _x=5_,
OEIS [A052918](https://oeis.org/A052918)

```
>>> (1.0 .. 13.0).collect { :n |
>>> 	fibonacci(n, 5.0)
>>> }
[
	1 5 26 135 701
	3640 18901 98145 509626 2646275
	13741001 71351280 370497401
]
```

With _x=6_,
continued fraction convergents to √10,
OEIS [A005668](https://oeis.org/A005668):

```
>>> (1.0 .. 13.0).collect { :n |
>>> 	fibonacci(n, 6.0)
>>> }
[
	1 6 37 228 1405
	8658 53353 328776 2026009 12484830
	76934989 474094764 2921503573
]
```

The Hosoya triangle,
OEIS [A058071](https://oeis.org/A058071):

```
>>> 1:11.triangularArray { :n :k |
>>> 	fibonacci(k)
>>> 	*
>>> 	fibonacci(n - k + 1)
>>> }
[
	 1;
	 1  1;
	 2  1  2;
	 3  2  2  3;
	 5  3  4  3  5;
	 8  5  6  6  5  8;
	13  8 10  9 10  8 13;
	21 13 16 15 15 16 13 21;
	34 21 26 24 25 24 26 21 34;
	55 34 42 39 40 40 39 42 34 55;
	89 55 68 63 65 64 65 63 68 55 89
]
```

Fibonacci entry points,
OEIS [A001177](https://oeis.org/A001177):

```
>>> 1:69.collect { :n |
>>> 	let k = 1;
>>> 	{
>>> 		k.fibonacci % n != 0
>>> 	}.whileTrue {
>>> 		k := k + 1
>>> 	};
>>> 	k
>>> }
[
	 1  3  4  6  5 12  8 6  12 15
	10 12  7 24 20 12  9 12 18 30
	 8 30 24 12 25 21 36 24 14 60
	30 24 20  9 40 12 19 18 28 30
	20 24 44 30 60 24 16 12 56 75
	36 42 27 36 10 24 36 42 58 60
	15 30 24 48 35 60 68 18 24
]
```

First few terms of the _(2,5)_ generalized Fibonacci sequence,
sometimes called the Evangelist sequence,
OEIS [A001060](https://oeis.org/A001060):

```
>>> 12.generalizedFibonacciSequence(2, 5)
[2 5 7 12 19 31 50 81 131 212 343 555]

>>> 0:11.collect { :n |
>>> 	(n + 4).fibonacci
>>> 	-
>>> 	(n - 1).fibonacci
>>> }
[2 5 7 12 19 31 50 81 131 212 343 555]
```

Leonardo numbers,
OEIS [A001595](https://oeis.org/A001595):

```
>>> 0:13.collect { :n |
>>> 	2 * (n + 1).fibonacci - 1
>>> }
[1 1 3 5 9 15 25 41 67 109 177 287 465 753]
```

The closed form is implemented using approximate floating point constants and functions,
and is accurate,
after rounding,
to only the 65th term:

```
>>> [64 65].collect { :n |
>>> 	[
>>> 		n.fibonacci,
>>> 		Float(n).fibonacciClosedForm
>>> 	]
>>> }
[
	10610209857723 10610209857722.656;
	17167680177565 17167680177564.438
]
```

For positive integer values where _x=1_ `fibonacci` is equivalent to `fibonacciNumber`,
which consults a cached table, is accurate, and answers an `Integer`:

```
>>> 175L.fibonacci
1672445759041379840132227567949787325L
```

The golden triangle,
OEIS [A180662](https://oeis.org/A180662):

```
>>> 0:10.triangularArray { :n :k |
>>> 	[k, k + 1].fibonacci.product
>>> }
[
	0;
	0 1;
	0 1 2;
	0 1 2 6;
	0 1 2 6 15;
	0 1 2 6 15 40;
	0 1 2 6 15 40 104;
	0 1 2 6 15 40 104 273;
	0 1 2 6 15 40 104 273 714;
	0 1 2 6 15 40 104 273 714 1870;
	0 1 2 6 15 40 104 273 714 1870 4895
]
```

Numbers having three ones in their base-phi representation,
OEIS [A104626](https://oeis.org/A104626):

```
>>> 4:12.collect { :n |
>>> 	fibonacci(2 * n - [3 5]).sum + 1
>>> }
[8 19 48 124 323 844 2208 5779 15128]
```

Convergents to _1+√3_,
the (2,2)-Fibonacci sequence,
OEIS [A002605](https://oeis.org/A002605):

```
>>> (0.0 .. 20.0).collect { :n |
>>> 	let a = n.fibonacci(2.sqrt);
>>> 	a * (2 ^ ((n - 1) / 2))
>>> }.round
[
	0 1 2 6 16 44 120 328 896 2448 6688
	18272 49920 136384 372608 1017984
	2781184 7598336 20759040 56714752
	154947584
]

>>> linearRecurrence([2 2], [0 1], 11)
[0 1 2 6 16 44 120 328 896 2448 6688]

>>> 0:10.collect { :n |
>>> 	let a = (1 + 3.sqrt) ^ n;
>>> 	let b = (1 - 3.sqrt) ^ n;
>>> 	let c = 2 * 3.sqrt;
>>> 	(a - b) / c
>>> }
[0 1 2 6 16 44 120 328 896 2448 6688]
```

The (3,3)-Fibonacci sequence,
OEIS [A030195](https://oeis.org/A030195):

```
>>> [3 3].linearRecurrence([0 1], 11)
[0 1 3 12 45 171 648 2457 9315 35316 133893]
```

_F(n)+n_,
OEIS [A002062](https://oeis.org/A002062):

```
>>> 0:13.fibonacci + 0:13
[0 2 3 5 7 10 14 20 29 43 65 100 156 246]
```

Fibonacci-type sequence based on division,
OEIS [A061083](https://oeis.org/A061083):

```
>>> [5 2].repeat(5) ^ 0:9.fibonacci
[
	1 2 5 4 125 32 390625 8192
	476837158203125 17179869184
]
```

_2^F(n)_,
OEIS [A000301](https://oeis.org/A000301):

```
>>> 2L ^ 0L:10L.fibonacci
[
	1 2 2 4 8 32 256 8192 2097152
	17179869184 36028797018963968L
]

>>> let c = 2L ^ 0L:10L.fibonacci;
>>> c.addFirst!(0);
>>> c.fromContinuedFraction
1.rabbitConstant
```

_3^F(n)_,
OEIS [A010098](https://oeis.org/A010098):

```
>>> 3 ^ 0:8.fibonacci
[1 3 3 9 27 243 6561 1594323 10460353203]
````

_2^n-F(n+2)_,
OEIS [A008466](https://oeis.org/A008466):

```
>>> let n = 0:12;
>>> 2 ^ n - (n + 2).fibonacci
[0 0 1 3 8 19 43 94 201 423 880 1815 3719]
```

Fibonacci numbers,
or rabbit sequence,
converted to decimal,
OEIS [A005203](https://oeis.org/A005203):

```
>>> let a = Map { :n |
>>> 	(n < 2L).if {
>>> 		n
>>> 	} {
>>> 		let f = (n - 1L).fibonacci;
>>> 		a[n - 1L] * (2L ^ f) + a[n - 2L]
>>> 	}
>>> };
>>> a[0L .. 10L]
[
	0
	1
	2
	5
	22
	181
	5814
	1488565
	12194330294
	25573364166211253L
	439347050970302571643057846L
]
```

The prefix sum of the Fibonacci numbers is equal to _F(n+2)-1_:

```
>>> 1:14.fibonacci
[1 1 2 3 5 8 13 21 34 55 89 144 233 377]

>>> 1:14.fibonacci.prefixSum
3:16.fibonacci - 1

>>> 1:13.fibonacci.prefixSum
[1 2 4 7 12 20 33 54 88 143 232 376 609]
```

Product of first _n_ Fibonacci numbers squared,
OEIS [A382910](https://oeis.org/A382910):

```
>>> 0:10.collect { :n |
>>> 	1:n.product { :j |
>>> 		j.fibonacci.square
>>> 	}
>>> }
[
	1 1 1
	4 36 900
	57600 9734400 4292870400
	4962558182400 15011738501760000L
]
```

Plot Fibonacci over a subset of the reals:

~~~spl svg=A
(-2.0 -- 2.0).functionPlot(fibonacci/1)
~~~

![](Help/Image/fibonacci-A.svg)

Fibonacci numbers modulo seven,
period is sixteen,
OEIS [A105870](https://oeis.org/A105870):

~~~spl svg=B oeis=A105870
(0:35.fibonacci % 7)
.discretePlot
~~~

![](Help/Image/fibonacci-B.svg)

Fibonacci numbers modulo ten,
period is sixty,
OEIS [A003893](https://oeis.org/A003893):

~~~spl svg=C oeis=A003893
(1:75.fibonacci % 10)
.discretePlot
~~~

![](Help/Image/fibonacci-C.svg)

Fibonacci modulo _n_,
OEIS [A002708](https://oeis.org/A002708):

~~~spl svg=D oeis=A002708
1:75.collect { :n |
	n.fibonacci % n
}.scatterPlot
~~~

![](Help/Image/fibonacci-D.svg)

Log plot of positive and negative Fibonacci numbers:

~~~spl svg=E
(-10.0 -- 10.0).functionPlot { :x |
	(x.fibonacci.abs + 1).log
}
~~~

![](Help/Image/fibonacci-E.svg)

Plot over a larger subset of the reals:

~~~spl svg=F
(-7.5 -- 7.5).functionPlot(
	fibonacci/1
)
~~~

![](Help/Image/fibonacci-F.svg)

Plot with _n=0.5_:

~~~spl svg=G
(-10.0 -- 10.0).functionPlot { :x |
	fibonacci(0.5, x)
}
~~~

![](Help/Image/fibonacci-G.svg)

Plot the Fibonacci polynomial for various orders:

~~~spl svg=H
(-2.0 -- 2.0).functionPlot(
	(1.0 .. 4.0).collect { :n |
		{ :x |
			fibonacci(n, x)
		}
	}
)
~~~

![](Help/Image/fibonacci-H.svg)

Number of representations of _n_ as a sum of distinct Fibonacci numbers,
OEIS [A000119](https://oeis.org/A000119):

~~~spl svg=I oeis=A000119
1L:150L.collect { :n |
	let a = Polynomial(Map[0L -> 1L, n -> n]);
	let m = 2L;
	let f = m.fibonacci;
	{ f <= n }.whileTrue {
		a := a * Polynomial(Map[0L -> 1L, f -> 1L]);
		m := m + 1L;
		f := m.fibonacci
	};
	a.coefficientList.at(n)
}.scatterPlot
~~~

![](Help/Image/fibonacci-I.svg)

The number of ways to express _n_ as the sum of an odd prime, a positive Fibonacci number and twice a positive Fibonacci number,
OEIS [A155114](https://oeis.org/A155114):

~~~spl svg=J oeis=A155114
let pq = { :m |
	m > 2 & { m.isPrime }
};
1:99.collect { :n |
	let a = 2 * 2.max(n / 2).log(2);
	2:a.collect { :x |
		let b = 2 * x.fibonacci;
		let c = 2 * 2.max(n - b).log(2);
		2:c.collect { :y |
			pq(n - b - y.fibonacci).boole
		}.sum
	}.sum
}.discretePlot
~~~

![](Help/Image/fibonacci-J.svg)

Smallest positive Fibonacci number divisible by _n_,
OEIS [A047930](https://oeis.org/A047930):

~~~spl svg=K oeis=A047930
let x = 1:250.fibonacci;
1L:100L.collect { :n |
	x.detect { :x |
		x.divisible(n)
	}
}.scatterPlot.log
~~~

![](Help/Image/fibonacci-K.svg)

Fibonacci modulo twelve,
period is twenty-four,
OEIS [A089911](https://oeis.org/A089911):

~~~spl svg=L oeis=A089911
(0:47.fibonacci % 12)
.discretePlot
~~~

![](Help/Image/fibonacci-L.svg)

Fibonacci modulo fourteen,
period is fourty-eight,
OEIS [A105995](https://oeis.org/A105995):

~~~spl svg=M oeis=A105995
(0:47.fibonacci % 14)
.discretePlot
~~~

![](Help/Image/fibonacci-M.svg)

Characteristic function of Fibonacci numbers,
OEIS [A010056](https://oeis.org/A010056):

~~~spl svg=N oeis=A010056
let a = 1:12.fibonacci;
let k = a.max;
1:k.collect { :n |
	a.includes(n).boole
}.discretePlot
~~~

![](Help/Image/fibonacci-N.svg)

Sum of digits of Fibonacci numbers,
OEIS [A004090](https://oeis.org/A004090):

~~~spl svg=O oeis=A004090
0:85.fibonacci.collect { :n |
	n.integerDigits.sum
}.discretePlot
~~~

![](Help/Image/fibonacci-O.svg)

The golden triangle,
OEIS [A180662](https://oeis.org/A180662):

~~~spl svg=P oeis=A180662
0:10.triangularArray { :n :k |
	[k, k + 1].fibonacci.product
}.catenate.discretePlot.log
~~~

![](Help/Image/fibonacci-P.svg)

Array,
read by ascending antidiagonals,
_F(j-1)×i+F(j)_,
OEIS [A109754](https://oeis.org/A109754):

~~~spl svg=Q oeis=A109754
0:11.antidiagonalArray { :i :j |
	(j = 0).if {
		0
	} {
		i * fibonacci(j - 1) + fibonacci(j)
	}
}.collect(reverse/1).catenate.discretePlot
~~~

![](Help/Image/fibonacci-Q.svg)

* * *

See also: binetsFormula, fibonacciClosedForm, fibonacciEntryPoint, fibonacciNumber, fibonacciPolynomial, fibonacciSequence, goldenRatio, lucasNumber, metallicMean

Guides: Integer Functions, Integer Sequence Functions

References:
_Mathematica_
[1](https://reference.wolfram.com/language/ref/Fibonacci.html),
_OEIS_
[1](https://oeis.org/A000045)
[2](https://oeis.org/A001605)
[3](https://oeis.org/A105870)
[4](https://oeis.org/A010048)
[5](https://oeis.org/A000071)
[6](https://oeis.org/A001595)
[7](https://oeis.org/A155114),
_Python_
[1](https://docs.sympy.org/latest/modules/functions/combinatorial.html#sympy.functions.combinatorial.numbers.fibonacci),
_W_
[1](https://en.wikipedia.org/wiki/Fibonacci_sequence)
[2](https://en.wikipedia.org/wiki/Hosoya%27s_triangle)
