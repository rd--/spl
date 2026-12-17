# supergoldenRatio

- _supergoldenRatio(n)_

Answer _n_ times the supergolden ratio, written ψ.

Decimal expansion,
OEIS [A092526](https://oeis.org/A092526):

```
>>> 1.0.supergoldenRatio
1.465571231876768

>>> 1D.supergoldenRatio(35L)
1.46557123187676802665673122521993910D
```

The supergolden ratio is a geometrical proportion close to 85/58:

```
>>> 1.0.supergoldenRatio
85.0 / 58.0

>>> (1.0.supergoldenRatio, 85.0 / 58.0)
(1.4656, 1.4655)
```

Its true value is the real solution of the equation _x^3=x^2+1_:

```
>>> let x = 1.0.supergoldenRatio;
>>> x ^ 2.0 + 1.0
(x ^ 3.0)
```

It has the closed form:

```
>>> 2/3 * cos(1/3 * arcCos(29/2)) + 1/3
1.0.supergoldenRatio
```

The continued fraction of its square begins as a permutation of the first six natural numbers,
and the next term is equal to their sum plus one:

```
>>> 1.supergoldenRatio
>>> .continuedFraction(12)
[1 2 6 1 3 5 4 22 1 1 4 1]

>>> [1 2 6 1 3 5 4].convergents
[
	1/1 3/2 19/13 22/15 85/58
	447/305 1873/1278
]

>>> (1.supergoldenRatio ^ 2)
>>> .continuedFraction(7)
[2 6 1 3 5 4 22]
```

Limit ratio of the Narayana sequence and related sequences:

```
>>> 21.narayanaSequence.last(3)
[595 872 1278]

>>> [595 872 1278].ratios
[1.4655 1.4656]

>>> linearRecurrence([1 0 1], [1 1 4], 19)
[
	  1   1   4   5   6
	 10  15  21  31  46
	 67  98 144 211 309
	453 664 973 1426
]

>>> [664 973 1426].ratios
[1.4654 1.4656]
```

The sum of the first eight subharmonics:

```
>>> 0:7.collect { :n |
>>> 	1.supergoldenRatio ^ -n
>>> }.sum
3
```

Almost integers:

```
>>> 1.0.supergoldenRatio ^ 11.0
67.000

>>> (2.sqrt.supergoldenRatio ^ 24)
>>> -
>>> 31.sqrt.pi.exp
24.0000
```

The supergolden rectangle,
partitiond into a unit square and two smaller supergolden rectangles:

~~~spl svg=A
let psi = 1.0.supergoldenRatio;
let y = psi ^ -3.0;
[
	Rectangle([0, 0], [psi 1]),
	Line([1 0; 1 1]),
	Line([1 y; psi y])
]
~~~

![](Help/Image/supergoldenRatio-A.svg)

Supergolden spiral:

~~~spl svg=B
let b = 1.0.supergoldenRatio.log / 0.5.pi;
(0.0 -- 8.pi).discretize(
	200,
	logarithmicSpiral(1.0, b)
).Line
~~~

![](Help/Image/supergoldenRatio-B.svg)

* * *

See also: goldenRatio, narayanaSequence

Guides: Integer Sequence Functions, Mathematical Constants

Unicode: U+003C8 ψ Greek Small Letter Psi

References:
_Mathematica_
[1](https://mathworld.wolfram.com/SupergoldenRatio.html)
[2](https://mathworld.wolfram.com/SupergoldenRectangle.html),
_OEIS_
[1](https://oeis.org/A092526)
[2](http://oeis.org/A369346)
[3](http://oeis.org/A381124)
[4](http://oeis.org/A381125),
_W_
[1](https://en.wikipedia.org/wiki/Supergolden_ratio)
