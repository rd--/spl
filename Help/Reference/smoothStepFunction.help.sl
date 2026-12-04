# smoothStepFunction

- _smoothStepFunction(n)_

Answer the _n_-th smoothStep function.
The zeroeth function is a straight line.
The first function is `smoothStep`.
The second function is `smootherstep`.

Evaluate at `Float`:

```
>>> let f/1 = 3.0.smoothStepFunction;
>>> f(1.0 / 3.0)
379.0 / 2187.0

>>> let f/1 = 15.0.smoothStepFunction;
>>> f(0.9125) > 1
true
```

Evaluate at `Fraction`:

```
>>> let f/1 = 3L.smoothStepFunction;
>>> f(1/3)
379/2187

>>> let f/1 = 15L.smoothStepFunction;
>>> f(73/80) > 1/1
false
```

Evaluate at `Float`:

```
>>> let f/1 = 3.0.smoothStepFunction;
>>> f(0.33)
0.1682
```

Six smoothStep functions:

~~~spl svg=A
(0.0 -- 1.0).functionPlot(
	[0 1 3 7 11 15].collect(
		smoothStepFunction/1
	)
)
~~~

![](Help/Image/smoothStepFunction-A.svg)

* * *

See also: binomialPascal, smoothStep, smootherStep

Guides: Interpolation Functions

References:
_Mathematica_
[1](https://resources.wolframcloud.com/FunctionRepository/resources/GeneralizedSmoothStep/),
_W_
[1](https://en.wikipedia.org/wiki/Smoothstep)
