# lucasL

- _lucasL(n, x=1)_

Answer Lucas number _Lₙ(x)_.

Values at fixed points:

```
>>> (1.0 .. 5.0).collect { :x |
>>> 	10.0.lucasL(x)
>>> }
[123.0 6726.0 154451.0 1860498.0 14250627.0]
```

Compute Lucas numbers,
OEIS [A000032](https://oeis.org/A000032)

```
>>> (0.0 .. 13.0).collect(lucasL/1)
[2 1 3 4 7 11 18 29 47 76 123 199 322 521]

>>> [1 1].linearRecurrence([2 1], 14)
[2 1 3 4 7 11 18 29 47 76 123 199 322 521]
```

Values at `zero`:

```
>>> 1.0.lucasL(0.0)
0.0

>>> 0.0.lucasL(0.0)
2.0
```

Non-integer _x_:

```
>>> 2.0.lucasL(1.73205)
5.0
```

Numbers having three ones in their base-phi representation,
OEIS [A104626](https://oeis.org/A104626):

```
>>> 4:17.collect { :n |
>>> 	lucasL(2.0 * n - 4.0, 1.0) + 1.0
>>> }
[
	8 19 48 124 323 844 2208 5779 15128
	39604 103683 271444 710648 1860499
]
```

Bisection of Lucas numbers,
OEIS [A005248](https://oeis.org/A005248):

```
>>> (0.0 .. 31.0; 2.0).lucasL(1.0)
[
	2 3 7 18 47 123 322 843 2207 5778
	15127 39603 103682 271443 710647
	1860498
]
```

Number of binary necklaces of length _n_ with no subsequence _00_,
OEIS [A000358](https://oeis.org/A000358):

```
>>> 1:16.collect { :n |
>>> 	n.divisorSum { :m |
>>> 		(n // m).eulerPhi * m.F.lucasL
>>> 	} // n
>>> }
[1 2 2 3 3 5 5 8 10 15 19 31 41 64 94 143]
```

_(L(P(n))-1)/P(n)_,
OEIS [A064723](https://oeis.org/A064723):

```
>>> 1:18.collect { :n |
>>> 	let m = n.prime;
>>> 	(m.F.lucasL - 1.0) / m
>>> }
[
	1 1 2
	4 18 40
	210 492 2786
	39650 97108 1459960
	9030450 22542396 141358274
	2249412290 36259245522 91815545800
]
```

Plot for various orders:

~~~spl svg=A
(-2.0 -- 2.0).functionPlot(
	(1.0 .. 4.0).collect { :n |
		{ :x |
			n.lucasL(x).min(14.0)
		}
	}
)
~~~

![](Help/Image/lucasL-A.svg)

Integer _n_ with _x=3_,
OEIS [A006497](https://oeis.org/A006497);

```
>>> (0.0 .. 12.0).collect { :n |
>>> 	n.lucasL(3.0)
>>> }
[
	2 3 11 36 119 393 1298 4287 14159
	46764 154451 510117 1684802
]

>>> linearRecurrence([3 1], [2 3], 10)
[2 3 11 36 119 393 1298 4287 14159 46764]
```

Negative _n_:

```
>>> -11.0.lucasL(1.0)
-199.0
```

Fibonacci-type sequence based on subtraction,
OEIS [A061084](https://oeis.org/A061084):

```
>>> (1.0 - 0:23).lucasL.round
[
	1 2 -1 3 -4 7 -11 18 -29 47 -76 123
	-199 322 -521 843 -1364 2207 -3571
	5778 -9349 15127 -24476 39603
]
```

* * *

See also: lucasNumber, lucasPolynomial, lucasSequence

Guides: Integer Functions, Integer Sequence Functions
