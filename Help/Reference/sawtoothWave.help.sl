# sawtoothWave

- _sawtoothWave(x)_

Answer a sawtooth wave that alternates between zero and one with unit period.

Evaluate symbolically:

```
>>> `x`.sawtoothWave
(fractionalPart x)
```

Evaluate numerically:

```
>>> 0.2.sawtoothWave
0.2
```

Threads over lists:

```
>>> [0/1 1/4 1/2 3/4 1/1].sawtoothWave
[0/1 1/4 1/2 3/4 0/1]

>>> [0.4 1.2 3.6].sawtoothWave
[0.4 0.2 0.6]
```

Plot over a subset of the reals:

~~~spl svg=A
(-2.0 -- 2.0).functionPlot(sawtoothWave/1)
~~~

![](Help/Image/sawtoothWave-A.svg)

Plot over unit domain:

~~~spl svg=B
sawtoothWave/1
.unitFunctionPlot
~~~

![](Help/Image/sawtoothWave-B.svg)

* * *

See also: Piecewise, clip, fractionalPart, mod, squareWave, triangleWave

Guides: Signal Processing Functions

References:
_Mathematica_
[1](https://mathworld.wolfram.com/SawtoothWave.html)
[2](https://reference.wolfram.com/language/ref/SawtoothWave.html),
_Python_
[1](https://docs.scipy.org/doc/scipy/reference/generated/scipy.signal.sawtooth.html),
_W_
[1](https://en.wikipedia.org/wiki/Sawtooth_wave)
