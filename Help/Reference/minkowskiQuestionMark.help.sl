# minkowskiQuestionMark

- _minkowskiQuestionMark(x)_

Answer Minkowski’s question mark function.

At a quadratic irrational number:

```
>>> ((3.sqrt - 1) / 2)
>>> .minkowskiQuestionMark
2/7
```

At `Float`:

```
>>> (1.0 + 5.0.sqrt / 7.0)
>>> .minkowskiQuestionMark
11822865281537472L
/
24019198012642645L

>>> 1.0.pi.minkowskiQuestionMark
3.015624761581421

>>> (13.0.sqrt - 7.0 / 6.0)
>>> .minkowskiQuestionMark
-5/9
```

At `Fraction` answers a dyadic rational:

```
>>> 7/11.minkowskiQuestionMark
23/32

>>> (7.0 / 11.0).minkowskiQuestionMark
23.0 / 32.0

>>> 77913/12387.minkowskiQuestionMark
>>> .isDyadicRational
true
```

At integer `Float`:

```
>>> 1.0.minkowskiQuestionMark
1.0

>>> 2.0.minkowskiQuestionMark
2.0
```

At `goldenRatio`:

```
>>> 1.0.goldenRatio
>>> .minkowskiQuestionMark
5.0 / 3.0

>>> (1.0.goldenRatio - 1.0)
>>> .minkowskiQuestionMark
2.0 / 3.0
```

Threads over lists:

```
>>> [0.0 0.5 2.sqrt]
>>> .minkowskiQuestionMark
[0.0 0.5 7/5]

>>> ([1 2] / 3)
>>> .minkowskiQuestionMark
[1/4 3/4]

>>> [2.sqrt / 2, 3.sqrt / 2]
>>> .minkowskiQuestionMark
[4/5 84/85]
```

The question-mark function is continuous and monotonically increasing, so it has an inverse:

```
>>> (7.0 / 5.0)
>>> .minkowskiQuestionMarkInverse
2.sqrt

>>> (5.0 / 3.0)
>>> .minkowskiQuestionMarkInverse
1.0.goldenRatio

>>> 3.015624761581421
>>> .minkowskiQuestionMarkInverse
1.0.pi

>>> (1.0 / 4.0)
>>> .minkowskiQuestionMarkInverse
1/3
```

The question-mark function has fixed points at 0, 1/2 and 1, and at least two more,
symmetric about the midpoint,
one at approximately 0.42037,
c.f. OEIS [A048819](https://oeis.org/A048819):

```
>>> [0.0 0.5 1.0 0.420372339423223]
>>> .minkowskiQuestionMark
[0.0 0.5 1.0 0.4203723394232]
```

Plot over the unit interval:

~~~spl svg=A
(0.0 -- 1.0).functionPlot(
	minkowskiQuestionMark/1
)
~~~

![](Help/Image/minkowskiQuestionMark-A.svg)

Plot difference from input:

~~~spl svg=B
(0.0 -- 2.0).functionPlot { :x |
	x.minkowskiQuestionMark - x
}
~~~

![](Help/Image/minkowskiQuestionMark-B.svg)

Plot from -2 to 2, _?(x)_ is surjective:

~~~spl svg=C
(-2.0 -- 2.0).functionPlot(
	minkowskiQuestionMark/1
)
~~~

![](Help/Image/minkowskiQuestionMark-C.svg)

* * *

See also: continuedFraction, minkowskiQuestionMarkInverse, sternBrocotTree

Guides: Mathematical Functions

References:
_Mathematica_
[1](https://mathworld.wolfram.com/MinkowskisQuestionMarkFunction.html)
[2](https://reference.wolfram.com/language/ref/MinkowskiQuestionMark.html),
_OEIS_
[1](https://oeis.org/A048819),
_W_
[1](https://en.wikipedia.org/wiki/Minkowski%27s_question-mark_function)
