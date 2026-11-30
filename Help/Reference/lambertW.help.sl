# lambertW

- _lambertW(x)_

Answer the Lambert W function, also called the ω function or product logarithm.

```
>>> 2.5.lambertW
0.958586

>>> (1.0 / 3.0).lambertW
0.257628

>>> 7/3.lambertW
0.925125

>>> 0.824361.lambertW
0.5
```

At `e` and `zero`:

```
>>> 1.0.e.lambertW
1.0

>>> 0.0.lambertW
0.0
```

Plot over a subset of the reals:

~~~spl svg=A
(0.0 -- 10.0).functionPlot(
	lambertW/1
)
~~~

![](Help/Image/lambertW-A.svg)

Polar plot:

~~~spl svg=B
(0.0 -- 6.pi).polarPlot(
	lambertW/1
)
~~~

![](Help/Image/lambertW-B.svg)

* * *

See also: exp, log, omegaConstant, productLog

Guides: Special Functions

References:
_Mathematica_
[1](http://mathworld.wolfram.com/LambertW-Function.html)
[2](https://reference.wolfram.com/language/ref/ProductLog.html),
_W_
[1](https://en.wikipedia.org/wiki/Lambert_W_function)
