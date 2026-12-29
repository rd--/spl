# fresnelC

- _fresnelC(z)_

Answer an approximation of the Fresnel integral _C(z)_.

Evaluate numerically:

```
>>> 1.8.fresnelC
0.333633

>>> 2.0.fresnelC
0.488253406075

>>> 0.0.fresnelC
0
```

Decimal expansion of the Fresnel cosine integral function at one,
OEIS [A099290](https://oeis.org/A099290):

```
>>> 1.0.fresnelC
0.7798934
```

Plot over a subset of the reals:

~~~spl svg=A
(-5.0 -- 5.0).functionPlot(200, fresnelC/1)
~~~

![](Help/Image/fresnelC-A.svg)

Intensity of a wave diffracted by a half-plane:

~~~spl svg=B
(-2.0 -- 4.0).functionPlot { :d |
	let a = 0.5 * ((d.fresnelS + 0.5) ^ 2.0);
	let b = 0.5 * ((d.fresnelC + 0.5) ^ 2.0);
	a + b
}
~~~

![](Help/Image/fresnelC-B.svg)

Plot a Cornu, or Euler, spiral, also called a clothoid:

~~~spl svg=C
(-4.0 -- 4.0).discretize(100L) { :x |
	[x.fresnelC, x.fresnelS]
}.Line
~~~

![](Help/Image/fresnelC-C.svg)

Plot _C(t)/S(t)_:

~~~spl svg=D
(0.5 -- 5.0).functionPlot { :x |
	x.fresnelC / x.fresnelS
}
~~~

![](Help/Image/fresnelC-D.svg)

Plot _S(t)/C(t)_:

~~~spl svg=E
(0.001 -- 5.0).functionPlot { :x |
	x.fresnelS / x.fresnelC
}
~~~

![](Help/Image/fresnelC-E.svg)

* * *

See also: erf, fresnelS

Guides: Special Functions

References:
_Mathematica_
[1](https://mathworld.wolfram.com/FresnelIntegrals.html)
[2](https://reference.wolfram.com/language/ref/FresnelC.html)
_W_
[1](https://en.wikipedia.org/wiki/Fresnel_integral)
