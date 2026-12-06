# exp

- _exp(x)_

Answers the exponential of _x_,
that is _e^x_.
`e` is the base of natural logarithms.

```
>>> 1.5.exp
4.48169

>>> 1.e ^ 1.5
4.48169

>>> 3.4.exp
29.9641

>>> -1.exp
0.367879

>>> 1.379.exp
3.970929
```

`exp` can take `Complex` number inputs:

```
>>> 2J9.exp
-6.73239J3.04517

>>> 2.5J1.exp
6.58223J10.2512

>>> (2.pi.i / 23).exp
0.9629J0.2698

>>> 3J4.exp
3J0.exp * 0J4.exp
```

`exp` threads elementwise over lists and matrices:

```
>>> [1 2 3].exp
[2.71828 7.38906 20.08554]

>>> [0, 1.5, 1I.pi, Infinity].exp
[1 4.48169 -1J0 Infinity]

>>> [-1 0 1].exp
[0.367879 1 2.71828]

>>> [1 2 1.e].exp
[2.71828 7.38906 15.15426]
```

The values at `zero`, `one`, `Infinity` and `NaN`:

```
>>> 0.exp
1

>>> 1.exp
1.e

>>> -1.exp
1 / 1.e

>>> Infinity.exp
Infinity

>>> -Infinity.exp
0

>> NaN.exp
NaN

>>> 0J0.exp
1J0
```

The inverse of `exp` is `log`:

```
>>> 123.45.exp.log
123.45

>>> 123.45.log.exp
123.45
```

Power series at real _x_, Taylor or Maclaurin series:

```
>>> let n = 11;
>>> let x = 1.5;
>>> 0:n.sum { :i |
>>> 	(x ^ i) / i.!
>>> }
4.48169

>>> let x = 1.5;
>>> x.exp
4.48169
```

Power series at complex _x_,
Taylor or Maclaurin series,
requires large intermediate floating point values:

```
>>> let n = 11;
>>> let x = 1.5J2.3;
>>> 0:n.sum { :i |
>>> 	(x ^ i) / i.!
>>> }
-2.98642J3.34221

>>> let x = 1.5J2.3;
>>> x.exp
-2.98604J3.34202
```

Functional equation:

```
>>> let x = 1.5;
>>> let y = 2.9;
>>> (x + y).exp
x.exp * y.exp
```

Euler’s forumula:

```
>>> let x = 1.5;
>>> x.cos + x.sin.I
x.I.exp

>>> let x = 1.5;
>>> (x.I.exp + x.-.I.exp) / 2
x.cos

>>> let x = 1.5;
>>> (x.I.exp - x.-.I.exp) / 2I
x.sin

>>> let x = 1.5;
>>> let a = 1 - (2 * x).I.exp;
>>> let b = 1 + (2 * x).I.exp;
>>> (a / b).i
x.tan
```

Almost integer:

```
>>> 1.pi.exp - 1.pi
19.999
```

At `Symbol`:

```
>> `m`.exp
(exp m)
```

Plot over a subset of the reals:

~~~spl svg=A
(-1.0 -- 1.0).functionPlot(exp/1)
~~~

![](Help/Image/exp-A.svg)

Plot `exp` alongside a Padé approximation:

~~~spl svg=B
(-1.0 -- 1.0).functionPlot([
	exp/1,
	expApproximation/1
])
~~~

![](Help/Image/exp-B.svg)

Plot over a subset of the complexes:

~~~spl png=C
[-2J-2 2J2].complexPlot { :z |
	z.exp
}
~~~

![](Help/Image/exp-C.png)

Plot the circle of Pythagorean fifths,
for thirteen places,
there are three interval sizes,
two sizes of semitone,
and the Pythagorean comma:

~~~spl svg=D
let r = 13.geometricProgression(1, 3 / 2);
let c = r.collect { :v |
	(2.pi.i * v.log2).exp
};
let p = c.realImaginary;
[
	Circle([0 0], 1),
	PointSet(p),
	Line(p)
]
~~~

![](Help/Image/exp-D.svg)

A Gaussian probability distribution function used by Xenakis in _Pithoprakta_,
shown for three values of shape parameter α:

~~~spl svg=E
let k = 1.pi.sqrt;
(-1.0 -- 1.0).functionPlot(
	[0.25 0.5 0.75].collect { :alpha |
		let a = alpha.square;
		let b = 2 / (alpha * k);
		{ :v |
			b * (v * v / a).-.exp
		}
	}
)
~~~

![](Help/Image/exp-E.svg)

A Poisson probability distribution function used by Xenakis in _Achorripsis_,
shown for three values of shape parameter λ:

~~~spl svg=F
(0.0 -- 4.0).functionPlot(
	[0.4 0.6 0.8].collect { :lambda |
		let a = lambda.-.exp;
		{ :k |
			(lambda ^ k) * a / k.!
		}
	}
)
~~~

![](Help/Image/exp-F.svg)

* * *

See also: ^, log

Guides: Mathematical Functions

References:
_Apl_
[1](https://aplwiki.com/wiki/Exponential),
_Csound_
[1](https://csound.com/docs/manual/exp.html),
_Dlmf_
[1](https://dlmf.nist.gov/4.2#iii),
_J_
[1](https://code.jsoftware.com/wiki/Vocabulary/hat),
_Maple_
[1](https://www.maplesoft.com/support/help/Maple/view.aspx?path=exp),
_Mathematica_
[1](https://mathworld.wolfram.com/ExponentialFunction.html)
[2](https://reference.wolfram.com/language/ref/Exp.html),
_Smalltalk_
5.6.7.7,
_W_
[1](https://en.wikipedia.org/wiki/Exponential_function)

Categories: Math
