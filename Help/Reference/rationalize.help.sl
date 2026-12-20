# rationalize

- _rationalize(x, ε=1E-5)_

Answer a `Fraction`,
or an `Integer`,
that approximates the floating point number _x_ given an error bound ε.

```
>>> 8.0.rationalize(1.0E-5)
8/1

>>> 1.0.pi.rationalize(1.0E-5)
355/113

>>> 6.75.rationalize(1.0E-2)
27/4

>>> 0.202898.rationalize(1.0E-4)
14/69
```

At `zero` and `one`:

```
>>> 0.0.rationalize
0/1

>>> 1.0.rationalize
1/1
```

Find rational approximations to within a given tolerance:

```
>>> 1.0.pi.rationalize(1.0E-2)
22/7

>>> 1.0.pi.rationalize(1.0E-12)
4272943/1360120

>>> 2.0.sqrt.exp.rationalize(1.0E-4)
218/53
```

Successive rational approximations to `pi`:

```
>>> (-1, -2 .. -10).collect { :n |
>>> 	1.0.pi.rationalize(10.0 ^ n)
>>> }
[
	16/5 22/7 201/64 333/106 355/113
	355/113 75948/24175 100798/32085
	103993/33102 312689/99532
]
```

At negative number:

```
>>> -0.220472.rationalize(0.0001)
-28/127
```

At `Fraction`,
answers `identity`,
or rationalizes according to ε:

```
>>> 1/3.rationalize
1/3

>>> 4272943/1360120
>>> .rationalize(1/100)
22/7
```

Threads over lists:

```
>>> [-2.50 0.10 0.25 0.60 0.75]
>>> .rationalize
[-5/2 1/10 1/4 3/5 3/4]

>>> [1.0.pi 1.0.e].rationalize(0.01)
[22/7 19/7]
```

* * *

See also: Fraction, continuedFraction, convergents, limitDenominator, semiconvergents

Guides: Number Functions

References:
_Mathematica_
[1](https://reference.wolfram.com/language/ref/Rationalize.html)

Categories: Converting, Math
