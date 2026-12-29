# ellipticE

- _ellipticE(m)_

Answer the complete elliptic integral of the second kind _E(m)_.

At specific values:

```
>>> 0.4.ellipticE
1.3994

>>> 0.123456789.ellipticE
1.5211

>>> -1.0.ellipticE
1.9101
```

At `one` and `zero`:

```
>>> 0.0.ellipticE
1/2.pi

>>> 1.0.ellipticE
1
```

At `Fraction`:

```
>>> 1/3.ellipticE
1.4303

>>> 2/3.ellipticE
1.2612
```

Threads over lists:

```
>>> [1 0; 0 1].ellipticE
[1 1/2.pi; 1/2.pi 1]
```

Decimal expansion of the arc length of the sine or cosine curve for one full period,
OEIS [A105419](https://oeis.org/A105419):

```
>>> 4.0 * 2.0.sqrt * 0.5.ellipticE
7.640395578055424
```

Plot over a subset of the reals:

~~~spl svg=A
(0.0 -- 1.0).functionPlot(ellipticE/1)
~~~

![](Help/Image/ellipticE-A.svg)

* * *

See also: ellipticK

Guides: Special Functions

References:
_Mathematica_
[1](https://mathworld.wolfram.com/EllipticIntegraloftheSecondKind.html)
[2](https://reference.wolfram.com/language/ref/EllipticE.html),
_W_
[1](https://en.wikipedia.org/wiki/Elliptic_integral)

Further Reading: Garrett 1963
