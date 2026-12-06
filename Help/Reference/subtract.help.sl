# subtract

- _m - n_

Answers the number _n_ subtracted from _m_,
or equally _m_ plus the negation of _n_.
The operator form is `-`.

At `Float`:

```
>>> 3.0 - 4.0
-1.0

>>> 3.0 + -4.0
-1.0

>>> 10.0 - 3.0
7.0

>>> 10.0 + -3.0
7.0

>>> 1.0 - 0.3
0.7

>>> (6.0 - 1.0) - 2.0
3.0

>>> 6.0 - (1.0 - 2.0)
7.0

>>> 1200.0 - 100.0
1100.0
```

At `Fraction`:

```
>>> 5/7 - 3/4
-1/28
```

Subtracting `Complex` numbers subtracts their components:

```
>>> 2J1 - 1J-1
1J2
```

Threads element-wise over lists:

```
>>> [1 2 3 4 5] - 0.5
[0.5 1.5 2.5 3.5 4.5]

>>> [-2 9 5] - [3 -4 6]
[-5 13 -1]

>>> (3 - [2 3 4.5]).sign
[1 0 -1]

>>> [1 2 3] - [4 5 6]
[-3 -3 -3]
```

As the argument to `reduce` and `foldRight`:

```
>>> [6 1 2].reduce(-)
(6 - 1) - 2

>>> [6 1 2].foldRight(-)
6 - (1 - 2)
```

At `Symbol`:

```
>> `m` - `n`
(- m n)
```

Plot the position of a falling stone,
described approximately by an algebraic expression:

~~~spl svg=A
(0.0, 0.01 .. 1.0).functionPlot { :x |
	20.0 - (17.0 * x * x)
}
~~~

![](Help/Image/subtract-A.svg)

* * *

See also: *, +, -, /, ^, negate

Guides: Arithmetic Functions, Binary Operators

References:
_Apl_
[1](https://aplwiki.com/wiki/Subtract),
_J_
[1](https://code.jsoftware.com/wiki/Vocabulary/minus),
_Haskell_
[1](https://hackage.haskell.org/package/base/docs/Prelude.html#v:-45-),
_Mathematica_
[1](https://mathworld.wolfram.com/Subtraction.html)
[2](https://mathworld.wolfram.com/Minus.html)
[3](https://mathworld.wolfram.com/ComplexSubtraction.html)
[4](https://mathworld.wolfram.com/Difference.html)
[5](https://reference.wolfram.com/language/ref/Subtract.html)
[6](https://reference.wolfram.com/language/ref/Minus.html),
_Octave_
[1](https://docs.octave.org/latest/Arithmetic-Ops.html#XREFminus),
_Smalltalk_
5.6.2.3,
_W_
[1](https://en.wikipedia.org/wiki/Subtraction)

Categories: Math, Operator
