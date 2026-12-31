# iterate

- _iterate(f/1, x)_
- _iterate(f/1, x, n)_

In the binary case,
answer an infinite `Stream` of repeated applications of the function _f_ to the object _x_.

```
>>> not/1.iterate(true).next(10)
[
	true false true false true
	false true false true false
]

>>> { :each |
>>> 	each + 3
>>> }.iterate(42).next(10)
[42 45 48 51 54 57 60 63 66 69]

>>> cos/1.iterate(1).next(10)
[
	1.0000 0.5403 0.8576 0.6543 0.7935
	0.7014 0.7640 0.7221 0.7504 0.7314
]
```

In the ternary case,
apply the function _f_ iteratively _n_ times, initially to _x_.

```
>>> { :x |
>>> 	(1 + x) ^ 2
>>> }.iterate(1, 3)
676

>>> sqrt/1.iterate(100, 4)
1.33352

>>> { :x |
>>> 	x ^ 2
>>> }.iterate(2, 3)
256

>>> let x = 2;
>>> 3.timesRepeat {
>>> 	x := x ^ 2
>>> };
>>> x
256

>>> 2 ^ 2 ^ 2 ^ 2
256

>>> cos/1.iterate(1, 9)
0.731404
```

The iteration function can operate on a list:

```
>>> let e = 0.2;
>>> let z = List(2, 1 - e);
>>> { :each |
>>> 	[e 0] + (each * z)
>>> }.iterate([1 1], 5)
[1 0.32768]
```

Use `withReturn` to exit an iteration:

```
>>> square/1.iterate(2L, 6)
18446744073709551616L

>>> { :return/1 |
>>> 	{ :x |
>>> 		(x > 1E6).if {
>>> 			x.return
>>> 		} {
>>> 			x ^ 2
>>> 		}
>>> 	}.iterate(2L, 6)
>>> }.withReturn
4294967296
```

To iterate a function of more than one argument,
the arguments can be put into a list:

```
>>> { :each |
>>> 	let [i, j] = each;
>>> 	[(i + j) / 2, (i * j).sqrt]
>>> }.iterate([0.5 1], 10)
[0.728396 0.728396]
```

Growth of annually compounded capital in 10 years:

```
>>> { :x | x * 1.05 }.iterate(1000, 10)
1628.89
```

Newton iterations for _2.sqrt_:

```
>>> { :x | x + (2 / x) / 2 }.iterate(1, 5)
1.41421
```

Consecutive pairs of Fibonacci numbers:

```
>>> { :x |
>>> 	[1 1; 1 0].dot(x)
>>> }.iterate([0 1], 10)
[55 34]
```

Derive the seven tone Pythagorean scale:

```
>>> { :n |
>>> 	(n * 3/2).octaveReduce
>>> }.iterate(1/1).next(7).sort!
[1/1 9/8 81/64 729/512 3/2 27/16 243/128]
```

The regular paper-folding (or dragon curve) sequence,
OEIS [A014707](https://oeis.org/A014707):

```
>>> { :l |
>>> 	l ++ [0] ++ (1 - l).reverse
>>> }.iterate([0], 5)
[
	0 0 1 0 0 1 1 0 0 0 1 1 0 1 1 0 0 0 1 0
	0 1 1 1 0 0 1 1 0 1 1 0 0 0 1 0 0 1 1 0
	0 0 1 1 0 1 1 1 0 0 1 0 0 1 1 1 0 0 1 1
	0 1 1
]
```

Show that the cumulative sum of approximate numbers can accumulate errors,
including in cases where multiplication does not:

```
>>> { :x |
>>> 	x + 0.01
>>> }.iterate(0, 100) > 1
true

>>> 0.01 * 100 > 1
false
```

Fractions are, of course, exact:

```
>>> { :x | x + 1/100 }.iterate(0, 100)
1/1
```

A complete binary tree:

```
>>> { :x | [x x] }.iterate('x', 4)
[
	[
		[
			['x', 'x'],
			['x', 'x']
		],
		[
			['x', 'x'],
			['x', 'x']
		]
	],
	[
		[
			['x', 'x'],
			['x', 'x']
		],
		[
			['x', 'x'],
			['x', 'x']
		]
	]
]
```

Plain Bob Infinity,
OEIS [A330612](https://oeis.org/A330612):

```
>>> { :a |
>>> 	let k = a.size;
>>> 	let m = a.max;
>>> 	a.add!(m + 1);
>>> 	a.insertAt!(m + 2, k);
>>> 	a
>>> }.iterate([2 3 1], 39)
[
	 2  3  5  1  7  4  9  6 11  8
	13 10 15 12 17 14 19 16 21 18
	23 20 25 22 27 24 29 26 31 28
	33 30 35 32 37 34 39 36 41 38
	43 40 45 42 47 44 49 46 51 48
	53 50 55 52 57 54 59 56 61 58
	63 60 65 62 67 64 69 66 71 68
	73 70 75 72 77 74 79 76 81 78
	80
]
```

Matrix plot of Reverend Back’s abbey floor,
the table indices _i_ are given by
OEIS [A118006](https://oeis.org/A118006):

~~~spl svg=A oeis=A118006 variant
let i = { :x |
	x ++ x ++ x.reverse
}.iterate([0 1], 2);
{ :x :y |
	(x + y) % 2
}.table(i, i).matrixPlot
~~~

![](Help/Image/iterate-A.svg)

Repeat string twice and remove last symbol,
initially _0,1_,
OEIS [A164349](https://oeis.org/A164349):

~~~spl svg=B oeis=A164349
{ :x |
	(x ++ x).allButLast
}.iterate([0 1], 7).discretePlot
~~~

![](Help/Image/iterate-B.svg)

Unique sequence representing an array read by antidiagonals in which the _i_-th row is this sequence itself multiplied by _i_,
OEIS [A283681](https://oeis.org/A283681):

~~~spl svg=C oeis=A283681
{ :x |
	let k = x.size + 1;
	1:k.collect { :n |
		let m = n - 1;
		1:m.collect { :i |
			x[n - i] * i
		}
	}.flatten
}.iterate([1 2], 4).scatterPlot
~~~

![](Help/Image/iterate-C.svg)

Trajectory of 1 under the morphism _1→12,2→123_ &etc,
OEIS [A007001](https://oeis.org/A007001):

~~~spl svg=D oeis=A007001
{ :c |
	c.collect { :n |
		[1 .. n + 1]
	}.catenate
}.iterate([1], 5).stepPlot
~~~

![](Help/Image/iterate-D.svg)

Fixed point of morphism _0→0,1→110_,
OEIS [A079559](https://oeis.org/A079559):

~~~spl svg=E oeis=A079559
let m = Map[0 -> [0], 1 -> [1 1 0]];
{ :x |
	x.collect { :i |
		m[i]
	}.catenate
}.iterate([1], 5).discretePlot
~~~

![](Help/Image/iterate-E.svg)

Iterate _w⧺w⧺ᴙ(w)_,
initially _0,1_,
OEIS [A118006](https://oeis.org/A118006):

~~~spl svg=F oeis=A118006
{ :w |
	w ++ w ++ w.reverse
}.iterate([0 1], 3).discretePlot
~~~

![](Help/Image/iterate-F.svg)

A Rauzy sequence,
the trajectory of one under the morphism _1→2,3;2→3;3→1_,
OEIS [A245553](https://oeis.org/A245553):

~~~spl svg=G oeis=A245553
let m = Map[1 -> [2 3], 2 -> [3], 3 -> [1]];
{ :x |
	x ++ x.collect { :n |
		m[n]
	}.catenate
}.iterate([1], 5).stepPlot
~~~

![](Help/Image/iterate-G.svg)

The number of entries in row _n_ of Pascal’s triangle not divisible by three,
OEIS [A006047](https://oeis.org/A006047):

~~~spl svg=H oeis=A006047
{ :x |
	[x, 2 * x, 3 * x].catenate
}.iterate([1], 5)
.scatterPlot
~~~

![](Help/Image/iterate-H.svg)

_Rationale:_
This notation can be more compact than a written out loop,
and can also be written in the middle of a sequence of bindings,
where a loop statement is not allowed.

* * *

See also: nestList, timesRepeat

Guides: Integer Sequence Functions, Stream Functions

References:
_Apl_
[1](https://aplwiki.com/wiki/Power_(operator)),
_Haskell_
[1](https://hackage.haskell.org/package/base/docs/Prelude.html#v:iterate),
_Mathematica_
[1](https://reference.wolfram.com/language/ref/Nest.html)
[2](https://reference.wolfram.com/language/ref/NestList.html),
_OEIS_
[1](https://oeis.org/A014707)
[2](https://oeis.org/A118006)
[3](https://oeis.org/A283681),
_W_
[1](https://en.wikipedia.org/wiki/Iterated_function)

Categories: Enumerating
