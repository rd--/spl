# arcSec

- _arcSec(z)_

Answers the arc secant of the complex number _z_ in radians.

`Float` arguments:

```
>>> 2.0.arcSec
1/3.pi

>>> 5.0.arcSec
1.36944

>>> (2.0 / 3.0.sqrt).arcSec
1/6.pi
```

At `one`:

```
>>> 1.0.arcSec
0

>>> -1.0.arcSec
1.pi
```

`arcSec` is not defined for the interval _(-1,1)_:

```
>>> [-0.5 0.0 0.5].arcSec
>>> .isFinite
[true false true]
```

`Complex` arguments:

```
>>> let z = 0.5J2.3;
>>> z.arcSec
1.487388J0.405414
```

At infinity:

```
>>> Infinity.arcSec
1/2.pi
```

Threads elementwise over lists:

```
>>> [-2 -1 0 1 2].arcSec
[2/3.pi 1.pi Infinity 0 1/3.pi]
```

Inverse is `sec`:

```
>>> let x = 1/3.pi;
>>> (x.arcSec.sec, x.sec.arcSec)
(x, x)
```

Relation to `arcCos`:

```
>>> let z = 1.65;
>>> z.arcSec
(1 / z).arcCos
```

Plot over a subset of the reals:

~~~spl svg=A
(-5.0 -- 5.0).functionPlot { :x |
	x.arcSec.real
}
~~~

![](Help/Image/arcSec-A.svg)

* * *

See also: arcSech, arcTanh, cos, sec, tan

Guides: Trigonometric Functions

References:
_Mathematica_
[1](https://mathworld.wolfram.com/InverseSecant.html)
[2](https://reference.wolfram.com/language/ref/ArcSec.html),
