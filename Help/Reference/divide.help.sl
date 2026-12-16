# divide

- _m / n_

Answers the number _m_ divided by the number _n_.
The operator form is `/`, also called `solidus`.

At `Float`:

```
>>> 77.0 / 11.0
7.0

>>> 77.0 * (11.0 ^ -1.0)
7.0

>>> 2.0 / 4.0
0.5

>>> 1.0 / 81.0
0.012345679
```

Divide threads element-wise over lists:

```
>>> [2 3 4 5] / 3
[2/3 1 4/3 5/3]

>>> [2 1 5] / [4 1 2]
[1/2 1 5/2]

>>> [3J1 2.5 4J5] / [2 1J1 0.2]
[1.5J0.5 1.25J-1.25 20J25]

>>> [2 4; 6 9] / [2 3]
[1 2; 2 3]
```

Divide is applied sequentially:

```
>>> 3 / 5 / 7 / 9
(3 / (5 * 7 * 9))
```

At `Integer`,
or at `Float` with a `Integer` operand,
answers a `Fraction`,
even if answer is an integer:

```
>>> let r = 12L / 3L;
>>> (r, r.isFraction)
(4/1, true)

>>> 12L / 3
4/1

>>> 12 / 3L
4/1

>>> let r = 2L / 3L;
>>> (r, r.isFraction)
(2/3, true)

>>> 2 / 3L
2/3

>>> 2L / 3
2/3

>>> 17L ^ 17L / 17L
48661191875666868481/1

>>> 1L / 1/1
1/1
```

At `Integer`, with collection operand:

```
>>> 1L / 1L:9L
[1 1/2 1/3 1/4 1/5 1/6 1/7 1/8 1/9]
```

At `Float` with integer values:

```
>>> [1.0 2.0 3.0] / 4.0
[0.25 0.5 0.75]

>>> 1.0 / [2.0 3.0 4.0]
[0.5 0.3333 0.25]
```

At `Complex` answers a `Complex`:

```
>>> 4J3 / 2J-1
1J2

>>> 9.4J6 / 1J1
7.7J-1.7

>>> 3J1 / 2
1.5J0.5

>>> 8J2 / 2J1
3.6J-0.8

>>> 1.0J0.0 / 1.5J1.0
0.461538J-0.307692
```

At `Fraction` answers a `Fraction`,
even if the answer is a whole number:

```
>>> 7/4 / 6/5
35/24

>>> 1/2 / 1/8
4/1

>>> 9/7 / 3
3/7
```

Division by `zero` may be `Infinity` or `NaN`:

```
>>> (5.0 / 0.0, 5L / 0L, 5/0)
(Infinity, Infinity, Infinity)

>>> (-5.0 / 0.0, -5L / 0L, -5/0)
(-Infinity, -Infinity, -Infinity)

>>> (0.0 / 0.0).isNaN
true

>>> 0L / 0L
Infinity

>>> (5J3 / 0).isNaN
true

>>> 5/3 / 0/1
Infinity

>>> -5/3 / 0/1
-Infinity
```

Integer division does not neccesarily answer an integer, c.f. `//`:

```
>>> 7 / 3
7/3

>>> 7 // 3
2
```

_(n-1)×n×(n+4)/6_,
OEIS [A005581](https://oeis.org/A005581):

```
>>> 0:9.collect { :n |
>>> 	(n - 1) * n * (n + 4) / 6
>>> }
[0 0 2 7 16 30 50 77 112 156]
```

_n×(n+1)×(n+8)/6_,
OEIS [A005581](https://oeis.org/A005581):

```
>>> 0:9.collect { :n |
>>> 	n * (n + 1) * (n + 8) / 6
>>> }
[0 3 10 22 40 65 98 140 192 255]
```

_(n-2)×(n-1)×(n+9)/6_,
OEIS [A060488](https://oeis.org/A060488):

```
>>> 3:12.collect { :n |
>>> 	(n - 2) * (n - 1) * (n + 9) / 6
>>> }
[4 13 28 50 80 119 168 228 300 385]
```

_(n^3+15n^2+14n)/6_,
OEIS [A096941](https://oeis.org/A096941):

```
>>> let p = Polynomial[0 14 15 1];
>>> p[1:10] / 6
[5 16 34 60 95 140 196 264 345 440]
```

At `Symbol`:

```
>> `m` / `n`
(/ m n)

>> `m`./
(/ 1 m)
```

Quiet and quieter pink noise:

~~~spl syn=A
pinkNoise() / [10 25]
~~~

Plot equal divisions of the unit interval _(0,1)_,
the _y_ coordinate is given by the order of the divisions:

~~~spl svg=A
1:20.collect { :y |
	(1:y / y).collect { :x |
		[x y]
	}
}.scatterPlot
~~~

![](Help/Image/divide-A.svg)

Triangle read by rows,
_n/k_ if _k_ is a divisor of _n_ else zero,
OEIS [A127093](https://oeis.org/A127093):

~~~spl svg=B oeis=A127093
1:14.triangularArray { :n :k |
	n.divisible(k).if { n / k } { 0 }
}.catenate.discretePlot
~~~

![](Help/Image/divide-B.svg)

* * *

See also: *, +, -, /, //, solidus, times

Guides: Arithmetic Functions, Binary Operators, Division Functions, Mathematical Functions

References:
_Apl_
[1](https://aplwiki.com/wiki/Divide),
_Haskell_
[1](https://hackage.haskell.org/package/base/docs/Prelude.html#v:-47-),
_J_
[1](https://code.jsoftware.com/wiki/Vocabulary/percent),
_Mathematica_
[1](https://mathworld.wolfram.com/Division.html)
[2](https://mathworld.wolfram.com/Divide.html)
[3](https://mathworld.wolfram.com/ComplexDivision.html)
[4](https://reference.wolfram.com/language/ref/Divide.html),
_Smalltalk_
5.6.2.4
5.6.2.29,
_W_
[1](https://en.wikipedia.org/wiki/Division_(mathematics))
[2](https://en.wikipedia.org/wiki/Division_by_zero)

Categories: Math, Operator
