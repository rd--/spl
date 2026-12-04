# signedPower

- _signedPower(x, y)_

Answer _x_ raised to the power _y_.

```
>>> 2.signedPower(3)
8
```

This method extends the usual definition of exponentiation,
and for negative _x_ answers:

> _-(-x^y)_

This behavior allows exponentiation of negative signal values by non-integer exponents.

```
>>> -0.25.signedPower(0.75)
-0.353553

>>> 0.25.signedPower(0.75)
0.353553

>>> -0.25.signedPower(0.0)
-1.0

>>> 0.25.signedPower(0.0)
1
```

Compare with `^`:

```
>>> -0.25 ^ 0.75
-0.25J0.25

>>> 0.25 ^ 0.75
0.353553

>>> -0.25 ^ 0.0
1.0

>>> 0.25 ^ 0.0
1.0
```

The operator form is `^*`:

```
>>> (2 ^* 3, 2 ^ 3)
(8, 8)

>>> (-0.25 ^* 0.75, -0.25 ^ 0.75)
(-0.353553, -0.25J0.25)

>>> 0 - (0.25 ^ 0.75)
-0.353553
```

At `Float` does not consider integer values specially,
and will not report integer overflow:

```
>>> 2L ^ 59L
576460752303423488L

>>> 2.0 ^* 59.0
576460752303423500.0

>>> Float(2L ^ 59L)
576460752303423500.0
```

Symmetric power with _x=-0.25_ and _y_ in _0,1_:

~~~spl svg=A
-0.25.signedPower(
	[0, 0.01 .. 1]
).linePlot
~~~

![](Help/Image/signedPower-A.svg)

_Note:_
The SuperCollider bindings implements both `power` and `signedPower` as the same function.

* * *

See also: ^, ^*, exp, log, power, powerMod, powerRange, sqrt

Guides: Mathematical Functions

References:
_Mathworks_
[1](https://mathworks.com/help/simulink/slref/mathfunction.html)
