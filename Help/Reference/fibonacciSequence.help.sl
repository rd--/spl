# fibonacciSequence

- _fibonacciSequence(n, k='Fibonacci')_

Answer a `List` of the first _n_ Fibonacci numbers.
The first entry is for _F(0)_.

Fibonacci numbers,
OEIS [A000045](https://oeis.org/A000045):

```
>>> 21.fibonacciSequence
[
	   0    1    1    2    3
	   5    8   13   21   34
	  55   89  144  233  377
	 610  987 1597 2584 4181
	6765
]

>>> 21.fibonacciSequence
[1 1].linearRecurrence([0L 1L], 21)
```

The limit ratio between consecutive terms is the golden ratio:

```
>>> 6765/4181
1.goldenRatio
```

C.f. `fibonacci` and `fibonacciNumber`:

```
>>> 0:20.collect(fibonacci/1)
[
	   0    1    1    2    3
	   5    8   13   21   34
	  55   89  144  233  377
	 610  987 1597 2584 4181
	6765
]
```

The Fibonacci Q-matrix:

```
>>> let q = [1 1; 1 0];
>>> q.matrixPower(23)
[
	46368 28657;
	28657 17711
]

>>> 25.fibonacciSequence
>>> .last(3)
[17711 28657 46368]
```

The first few Fibonacci primes,
OEIS [A005478](https://oeis.org/A005478):

```
>>> 30.fibonacciSequence
>>> .select(isPrime/1)
[2 3 5 13 89 233 1597 28657 514229]
```

Indices of first few prime Fibonacci numbers,
where _F(0)=0_,
OEIS [A001605](https://oeis.org/A001605):

```
>>> let k = 50;
>>> let f = k.fibonacciSequence;
>>> 1:k.select { :i |
>>> 	f[i].isPrime
>>> } - 1
[3 4 5 7 11 13 17 23 29 43 47]
```

The Fibonacci number _F(100)_:

```
>>> 100.fibonacciNumber
354224848179261915075L

>>> 101.fibonacciSequence.last
354224848179261915075L
```

Closed form, see also `binetsFormula`:

```
>>> let phi = 1.goldenRatio;
>>> ((phi ^ [1 .. 13]) / 5.sqrt).round
[1 1 2 3 5 8 13 21 34 55 89 144 233]
```

The multiplicative dual of the Fibonacci sequence,
OEIS [007660](https://oeis.org/A007660):

```
>>> { :a :n |
>>> 	a[n - 1] * a[n - 2] + 1
>>> }.recurrenceTable([0L 0L], 13)
[
	0 0 1 1 2 3 7 22 155 3411
	528706 1803416167 953476947989903
]
```

The Fibonacci sequence modulo three,
period is eight,
OEIS [A082115](https://oeis.org/A082115):

```
>>> 16.fibonacciSequence % 3
[
	0 1 1 2 0 2 2 1
	0 1 1 2 0 2 2 1
]

>>> 3.pisanoPeriod
8
```

The semi-Fibonacci sequence,
OEIS [A030067](https://oeis.org/A030067):

```
>>> 23.fibonacciSequence(
>>> 	'Semi-Fibonacci'
>>> )
[
	 1  1  2  1  3  2  5  1  6  3
	 9  2 11  5 16  1 17  6 23  3
	26  9 35
]
```

The semi-Fibonacci numbers,
OEIS [A030068](https://oeis.org/A030068):

```
>>> let n = 23;
>>> (n * 2).fibonacciSequence(
>>> 	'Semi-Fibonacci'
>>> ).atAll(2 * 1:n - 1)
[
	  1   2   3   5   6
	  9  11  16  17  23
	 26  35  37  48  53
	 69  70  87  93 116
	119 145 154
]
```

The fist differences of the semi-Fibonacci numbers,
OEIS [A030068](https://oeis.org/A030068),
is the semi-Fibonacci sequence,
OEIS [A030067](https://oeis.org/A030067):

```
>>> let n = 24;
>>> (n * 2).fibonacciSequence(
>>> 	'Semi-Fibonacci'
>>> ).atAll(2 * 1:n - 1).differences
[
	 1  1  2  1  3  2  5  1  6  3
	 9  2 11  5 16  1 17  6 23  3
	26  9 35
]
```

Second-order Fibonacci numbers,
OEIS [A010049](https://oeis.org/A010049):

```
>>> [2 1 -2 -1].linearRecurrence(
>>> 	[0 1 1 3], 14
>>> )
[0 1 1 3 5 10 18 33 59 105 185 324 564 977]
```

Fibonacci sequence beginning _1,5_,
OEIS [A022095](https://oeis.org/A022095):

```
>>> 13.generalizedFibonacciSequence(1, 5)
[1 5 6 11 17 28 45 73 118 191 309 500 809]

>>> [1 1].linearRecurrence([1 5], 13)
[1 5 6 11 17 28 45 73 118 191 309 500 809]
```

Fibonacci sequence beginning _1,6_,
OEIS [A022096](https://oeis.org/A022096):

```
>>> 13.generalizedFibonacciSequence(1, 6)
[1 6 7 13 20 33 53 86 139 225 364 589 953]

>>> [1 1].linearRecurrence([1 6], 13)
[1 6 7 13 20 33 53 86 139 225 364 589 953]
```

Fibonacci sequence beginning _1,7_,
OEIS [A022097](https://oeis.org/A022097):

```
>>> 13.generalizedFibonacciSequence(1, 7)
[1 7 8 15 23 38 61 99 160 259 419 678 1097]
```

The (3,2) generalized Fibonacci sequence,
OEIS [A013655](https://oeis.org/A013655):

```
>>> 17.generalizedFibonacciSequence(3, 2)
[
	3 2 5 7 12 19 31 50 81 131
	212 343 555 898 1453 2351 3804
]

>>> [1 1].linearRecurrence([3 2], 10)
[3 2 5 7 12 19 31 50 81 131]
```

Fibonacci modulo _n_,
OEIS [A002708](https://oeis.org/A002708):

~~~spl svg=A oeis=A002708
let n = 201L;
(n.fibonacciSequence % (1L .. 200L))
.scatterPlot
~~~

![](Help/Image/fibonacciSequence-A.svg)

The semi-Fibonacci sequence,
OEIS [A030067](https://oeis.org/A030067):

~~~spl svg=B oeis=A030067
125.fibonacciSequence(
	'Semi-Fibonacci'
).scatterPlot.log
~~~

![](Help/Image/fibonacciSequence-B.svg)

A variant of the semi-Fibonacci numbers,
OEIS [A109671](https://oeis.org/A109671):

~~~spl svg=C oeis=A109671
let a = Map { :n |
	(n = 1L).if {
		1L
	} {
		n.isEven.if {
			a[n // 2L]
		} {
			let p = a[n - 2L];
			let q = a[(n - 1L) // 2L];
			(p - q > 0L).if {
				p - q
			} {
				p + q
			}
		}
	}
};
a[1L .. 150L].scatterPlot
~~~

![](Help/Image/fibonacciSequence-C.svg)

The exact power of two that divides the _n_-th Fibonacci number,
OEIS [A060865](https://oeis.org/A060865):

~~~spl svg=D oeis=A060865
let n = 65.fibonacciSequence;
let e = n.integerExponent(2L);
(2L ^ e).discretePlot
~~~

![](Help/Image/fibonacciSequence-D.svg)

* * *

See also: binetsFormula, fibonacci, fibonacciNumber, fibonacciWord, generalizedFibonacciSequence, goldenRatio, linearRecurrence, pellSequence

Guides: Integer Sequence Functions, Mathematical Sequences

References:
_Mathematica_
[1](https://mathworld.wolfram.com/FibonacciNumber.html)
[2](https://mathworld.wolfram.com/FibonacciQ-Matrix.html)
[3](https://mathworld.wolfram.com/GeneralizedFibonacciNumber.html),
_OEIS_
[1](https://oeis.org/A000045)
[2](https://oeis.org/A005478)
[3](https://oeis.org/A001605)
[4](https://oeis.org/A082115),
_W_
[1](https://en.wikipedia.org/wiki/Fibonacci_sequence)
[2](https://en.wikipedia.org/wiki/Generalizations_of_Fibonacci_numbers)
