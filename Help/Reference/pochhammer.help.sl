# pochhammer

- _pochhammer(a, n)_

Answer the Pochhammer symbol _(a)ₙ_,
also called the rising factorial.

Evaluate at integers:

```
>>> pochhammer(10L, 6L)
3603600L

>>> pochhammer(-4L, 2L)
12L

>>> pochhammer(0L, 1285L)
0L

>>> [1L .. 5L].collect { :a |
>>> 	pochhammer(a, 2L)
>>> }
[2 6 12 20 30]
```

Evaluate at reals:

```
>>> pochhammer(2.4, 8.5)
2.31022E6

>>> pochhammer(1.5, 0.5)
2 / 1.pi.sqrt

>>> pochhammer(1 / 3, 7)
505.97165
```

Evaluate at `Complex`:

```
>>> pochhammer(2J5, 0J8)
Complex(2.13868E-6, 1.42187E-6)
```

Number of permutations of _n_ things _k_ at a time,
OEIS [A008279](https://oeis.org/A008279):

```
>>> 0:7.triangularArray { :n :k |
>>> 	pochhammer(n - k + 1, k)
>>> }
[
	1;
	1 1;
	1 2 2;
	1 3 6 6;
	1 4 12 24 24;
	1 5 20 60 120 120;
	1 6 30 120 360 720 720;
	1 7 42 210 840 2520 5040 5040
]
```

Plot over a subset of the reals:

~~~spl svg=A
(-0.5 -- 4.0).functionPlot { :x |
	pochhammer(x, 0.5).clip(-1.5, 2)
}
~~~

![](Help/Image/pochhammer-A.svg)

Plot over a subset of the complexes:

~~~spl png=B
[-2J-2 2J2].complexPlot { :a |
	pochhammer(a, 2)
}
~~~

![](Help/Image/pochhammer-B.png)

Plot the Pochhammer function for various orders:

~~~spl svg=C
(-3.95 -- 4.0).functionPlot(
	[1.0 .. 4.0].collect { :n |
		{ :a |
			pochhammer(a, n)
			.clip(-30.0, 50.0)
		}
	}
)
~~~

![](Help/Image/pochhammer-C.svg)

Plot the Pochhammer function varying _a_:

~~~spl svg=D
(-5.95 -- 2.0).functionPlot(
	[0.0 .. 4.0].collect { :a |
		{ :n |
			pochhammer(a, n)
			.clip(-5.0, 6.0)
		}
	}
)
~~~

![](Help/Image/pochhammer-D.svg)

* * *

See also: beta, binomial, factorial, factorialPower, gamma

Guides: Combinatorial Functions, Special Functions

References:
_Mathematica_
[1](https://mathworld.wolfram.com/PochhammerSymbol.html)
[2](https://reference.wolfram.com/language/ref/Pochhammer.html),
_OEIS_
[1](https://oeis.org/A008279),
_W_
[1](https://en.wikipedia.org/wiki/Falling_and_rising_factorials)
