# nestWhileList

- _nestWhileList(f/1, i, g/1)_

Answer a `List` of the results of applying the function _f_ repeatedly,
starting with the value _i_,
and continuing until applying the predicate function _g_ to the result no longer yields `true`.

Keep dividing by 2 until the result is no longer an even number:

```
>>> { :x |
>>> 	x / 2
>>> }.nestWhileList(
>>> 	123456,
>>> 	isEven/1
>>> )
[
	123456 61728 30864 15432 7716
	  3858  1929
]
```

Iterate taking logarithms until the result is no longer positive:

```
>>> log/1.nestWhileList(
>>> 	100,
>>> 	isPositive/1
>>> )
[100 4.60517 1.52718 0.42342 -0.85938]
```

Continue until the result is no longer greater than 1:

```
>>> { :x |
>>> 	(x / 2).floor
>>> }.nestWhileList(20) { :x |
>>> 	x > 1
>>> }
[20 10 5 2 1]
```

Find successive integers until a prime is reached:

```
>>> { :x |
>>> 	x + 1
>>> }.nestWhileList(899) { :x |
>>> 	x.isPrime.not
>>> }
[899 900 901 902 903 904 905 906 907]
```

Find the multiplicative order of 2 modulo 19:

```
>>> { :x |
>>> 	(x * 2) % 19
>>> }.nestWhileList(2) { :x |
>>> 	x != 1
>>> }
[
	 2  4  8 16 13  7 14  9 18 17
	15 11  3  6 12  5 10  1
]
```

Evaluate the Collatz, or hailstone, sequence beginning at nine,
OEIS [A033479](https://oeis.org/A033479):

```
>>> { :n |
>>> 	n.isOdd.if {
>>> 		3 * n + 1
>>> 	} {
>>> 		n // 2
>>> 	}
>>> }.nestWhileList(9) { :n |
>>> 	n > 1
>>> }
[
	9 28 14 7 22 11 34 17 52 26
	13 40 20 10 5 16 8 4 2 1
]
```

Forward differences:

```
>>> { :x |
>>> 	x.drop(1) - x.drop(-1)
>>> }.nestWhileList(
>>> 	[90 47 58 29 22 32 55 5 55 73]
>>> ) { :x |
>>> 	x.size > 1
>>> }
[
	90 47 58 29 22 32 55 5 55 73;
	-43 11 -29 -7 10 23 -50 50 18;
	54 -40 22 17 13 -73 100 -32;
	-94 62 -5 -4 -86 173 -132;
	156 -67 1 -82 259 -305;
	-223 68 -83 341 -564;
	291 -151 424 -905;
	-442 575 -1329;
	1017 -1904;
	-2921
]
```

Count the number steps to reach a particular stop condition when iterating a map,
OEIS [A063574](https://oeis.org/A063574):

~~~spl svg=A oeis=A063574
1:105.collect { :n |
	{ :x |
		x.isEven.if {
			(3 * x) / 2
		} {
			(3 * x + 1) / 2
		}
	}.nestWhileList(n) { :x |
		x % 4 != 1
	}.size - 1
}.scatterPlot
~~~

![](Help/Image/nestWhileList-A.svg)

Multiplicative persistence,
OEIS [A031346](https://oeis.org/A031346):

~~~spl svg=B oeis=A031346
1:85.collect { :n |
	{ :x |
		x.integerDigits.product
	}.nestWhileList(n) { :x |
		x >= 10
	}.size - 1
}.stepPlot
~~~

![](Help/Image/nestWhileList-B.svg)

Two-multiplicative persistence,
OEIS [A031348](https://oeis.org/A031348):

~~~spl svg=C oeis=A031348
1:65.collect { :n |
	{ :x |
		(x.integerDigits ^ 2).product
	}.nestWhileList(n) { :x |
		x > 1
	}.size - 1
}.stepPlot
~~~

![](Help/Image/nestWhileList-C.svg)

* * *

See also: iterate, nestList, nestWhile, takeWhile

Guides: List Functions

References:
_Mathematica_
[1](https://reference.wolfram.com/language/ref/NestWhileList.html)

Categories: Enumerating
