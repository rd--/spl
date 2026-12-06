# times

- _m * n_

Answer the number _m_ multiplied by _n_.
The operator form is `*`.

At `Integer`:

```
>>> 2L * 3L * 4L
24L

>>> -5 * 12
-60
```

Threads element-wise over lists:

```
>>> 2 * [3 4 5]
[6 8 10]

>>> [2 3 4] * 5
[10 15 20]

>>> [1 2 3] * [4 5 6]
[4 10 18]
```

A cyclic number, rotations of the digits are successive integer multiples:

```
>>> 1:6 * 142857
[
	142857
	285714
	428571
	571428
	714285
	857142
]
```

At `Fraction` answers a `Fraction`,
even if the answer is a whole number:

```
>>> 18/17 * 17/16
9/8

>>> 1/2 * 8/1
4/1
```

A `Fraction` times a `Float` is a `Float`:

```
>>> 3/5 * 2.0
1.2

>>> 2.0 * 3/5
1.2
```

Vector times matrix:

```
>>> [-1 0 1] * [1 2; 3 4; 5 6]
[-1 -2; 0 0; 5 6]

>>> [-1 1] * [1 2; 3 4; 5 6]
[-1 -2; 3 4; -5 -6]

>>> [0 1] * [1 2; 3 4; 5 6]
[0 0; 3 4; 0 0]
```

Matrix times vector:

```
>>> [1 2; 3 4; 5 6] * [-1 0 1]
[-1 -2; 0 0; 5 6]

>>> [1 2; 3 4; 5 6] * [-1 1]
[-1 -2; 3 4; -5 -6]
```

Matrix times matrix:

```
>>> [1 2; 3 4] * [1 0; 3 2]
[1 0; 9 8]

>>> [1 2; 3 4; 5 6] * [-1 1; 0 0; 1 -1]
[-1 2; 0 0; 5 -6]

>>> [1 2; 3 4; 5 6] * [-1 1; 1 -1]
[-1 2; 3 -4; -5 6]
```

For the matrix product see `dot`:

```
>>> [1 2; 3 4].dot([1 0; 3 2])
[7 4; 15 8]
```

As argument to `reduce`:

```
>>> 1:9.reduce(*)
362880
```

Evaluate using both apply and method send syntaxes:

```
>>> *(3, 4)
12

>>> 3.*(4)
12
```

_3n_,
OEIS [A008585](https://oeis.org/A008585):

```
>>> 3 * 0:13
[0 3 6 9 12 15 18 21 24 27 30 33 36 39]
```

_3n+1_,
OEIS [A016777](https://oeis.org/A016777):

```
>>> 3 * 0:13 + 1
[1 4 7 10 13 16 19 22 25 28 31 34 37 40]
```

At `Symbol`:

```
>> `m` * `n`
(* m n)
```

Multiples of ten,
OEIS [A008592](https://oeis.org/A008592):

```
>>> 0:11 * 10
[0 10 20 30 40 50 60 70 80 90 100 110]
```

Multiples of five,
OEIS [A008587](https://oeis.org/A008587):

```
>>> 0:11 * 5
[0 5 10 15 20 25 30 35 40 45 50 55]
```

Multiples of eight,
OEIS [A008590](https://oeis.org/A008590):

```
>>> 0:11 * 8
[0 8 16 24 32 40 48 56 64 72 80 88]
```

Multiples of nine,
OEIS [A008591](https://oeis.org/A008591):

```
>>> 0:11 * 9
[0 9 18 27 36 45 54 63 72 81 90 99]
```

_4n+1_,
OEIS [A016813](https://oeis.org/A016813):

```
>>> (4 * 0:13) + 1
[1 5 9 13 17 21 25 29 33 37 41 45 49 53]

>>> [1, 5 .. 53]
[1 5 9 13 17 21 25 29 33 37 41 45 49 53]

>>> [2 -1].linearRecurrence([1 5], 14)
[1 5 9 13 17 21 25 29 33 37 41 45 49 53]
```

_12n+5_,
OEIS [A017581](https://oeis.org/A017581):

```
>>> (12 * 0:11) + 5
[5 17 29 41 53 65 77 89 101 113 125 137]

>>> [5, 17 .. 137]
[5 17 29 41 53 65 77 89 101 113 125 137]

>>> [2 -1].linearRecurrence([5 17], 12)
[5 17 29 41 53 65 77 89 101 113 125 137]
```

_2n(2n+1)_,
OEIS [A002943](https://oeis.org/A002943):

```
>>> let n = 0:15;
>>> 2 * n * (2 * n + 1)
[
	  0   6  20  42  72
	110 156 210 272 342
	420 506 600 702 812
	930
]
```

_2n(2n-1)_,
OEIS [A002939](https://oeis.org/A002939):

```
>>> let n = 0:15;
>>> 2 * n * (2 * n - 1)
[
	  0   2  12  30  56
	 90 132 182 240 306
	380 462 552 650 756
	870
]
```

Second hexagonal numbers,
OEIS [A014105](https://oeis.org/A014105):

```
>>> let n = 0:11;
>>> n * (2 * n + 1)
[0 3 10 21 36 55 78 105 136 171 210 253]

>>> [3 -3 1].linearRecurrence([0 3 10], 12)
[0 3 10 21 36 55 78 105 136 171 210 253]
```

Decagonal numbers,
OEIS [A001107](https://oeis.org/A001107):

```
>>> let n = 0:11;
>>> n * (4 * n - 3)
[0 1 10 27 52 85 126 175 232 297 370 451]

>>> 10.polygonalNumber(0:11)
[0 1 10 27 52 85 126 175 232 297 370 451]

>>> [3 -3 1].linearRecurrence([0 1 10], 12)
[0 1 10 27 52 85 126 175 232 297 370 451]
```

Decagonal pyramidal numbers,
OEIS [A007585](https://oeis.org/A007585):

```
>>> let n = 0:10;
>>> n * (n + 1) * (8 * n - 5) / 6
[0 1 11 38 90 175 301 476 708 1005 1375]
```

Twice pentagonal numbers,
OEIS [A049450](https://oeis.org/A049450):

```
>>> let n = 0:10;
>>> n * (3 * n - 1)
[0 2 10 24 44 70 102 140 184 234 290]
```

Twice second pentagonal numbers,
OEIS [A049451](https://oeis.org/A049451):

```
>>> let n = 0:10;
>>> n * (3 * n + 1)
[0 4 14 30 52 80 114 154 200 252 310]
```

Rhombic matchstick numbers,
OEIS [A045944](https://oeis.org/A045944)

```
>>> let n = 0:10;
>>> n * (3 * n + 2)
[0 5 16 33 56 85 120 161 208 261 320]
```

Octagonal numbers,
OEIS [A000567](https://oeis.org/A000567):

```
>>> let n = 0:10;
>>> n * (3 * n - 2)
[0 1 8 21 40 65 96 133 176 225 280]
```

Multiples of sixteen,
OEIS [A008598](https://oeis.org/A008598):

```
>>> 0:10 * 16
[0 16 32 48 64 80 96 112 128 144 160]
```

_6n+3_,
OEIS [A016945](https://oeis.org/A016945):

```
>>> 6 * 0:13 + 3
[3 9 15 21 27 33 39 45 51 57 63 69 75 81]
```

_6n+4_,
OEIS [A016957](https://oeis.org/A016957):

```
>>> 6 * 0:13 + 4
[4 10 16 22 28 34 40 46 52 58 64 70 76 82]
```

_9n+1_,
OEIS [A017173](https://oeis.org/A017173):

```
>>> 9 * 0:13 + 1
[1 10 19 28 37 46 55 64 73 82 91 100 109 118]
```

At `Integer` and `Float`,
the answer type is `Float`:

```
>>> 23L * 0.5
11.5

>>> 0.5 * 0L
0.0
```

Quiet and quieter pink noise:

~~~spl syn=A
pinkNoise() * [0.1 0.05]
~~~

Plot multiples of each the integers up to _n_ extending to _m_,
the _y_ coordinate is given by the multiplier:

~~~spl svg=A
let m = 40;
let n = 20;
1:n.collect { :y |
	let k = m // y;
	(1:k * y).collect { :x |
		[x y]
	}
}.scatterPlot
~~~

![](Help/Image/times-A.svg)

Matrix plot of multiplication table modulo nineteen:

~~~spl svg=B
let m = 19;
let n = [0 .. m - 1];
{ :i :j |
	i * j % m
}.table(n, n)
.matrixPlot
~~~

![](Help/Image/times-B.svg)

* * *

See also: *, +, -, /, ^, cross, divide, dot, product, sign

Guides: Arithmetic Functions, Binary Operators

References:
_Apl_
[1](https://aplwiki.com/wiki/Times),
_Haskell_
[1](https://hackage.haskell.org/package/base/docs/Prelude.html#v:-42-),
_J_
[1](https://code.jsoftware.com/wiki/Vocabulary/star),
_Mathematica_
[1](https://mathworld.wolfram.com/Times.html)
[2](https://mathworld.wolfram.com/Multiplication.html)
[3](https://mathworld.wolfram.com/ComplexMultiplication.html)
[4](https://reference.wolfram.com/language/ref/Times.html),
_Octave_
[1](https://docs.octave.org/latest/Arithmetic-Ops.html#XREFtimes),
_Smalltalk_
5.6.2.1,
_W_
[1](https://en.wikipedia.org/wiki/Multiplication)
[2](https://en.wikipedia.org/wiki/Vector_multiplication)
[3](https://en.wikipedia.org/wiki/Hadamard_product_(matrices))

Unicode: U+00D7 × Multiplication Sign, U+00B7 · Middle Dot

Categories: Math, Operator
