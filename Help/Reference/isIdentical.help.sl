# isIdentical

- _x == y_

Answers `true` if the object _x_ is identical to another object _y_,
else `false`.
`identical` decides if two values are references to the same object.
The operator form is `==`.

Equal strings are identical:

```
>>> 'abc' == 'abc'
true

>>> 'abc' == `abc`
false
```

Equal integers are identical:

```
>>> 123L == 123L
true

>>> 123L == 123.0
false
```

Equal complex numbers, fractions and lists are not identical.

At `Complex`:

```
>>> 1J1 == 1J1
false

>>> 1J1 = 1J1
true
```

At `Fraction`:

```
>>> 1/3 == 1/3
false

>>> 1/3 = 1/3
true
```

At `List`:

```
>>> [1 2 3] == [1 2 3]
false

>>> [1 2 3] = [1 2 3]
true
```

At `Float`,
negative zero is equal to,
and therefore identical to,
zero:

```
>>> -0.0 == 0.0
true
```

`Function`s can be compared for identity,
including the function `==`:

```
>>> == == ==
true
```

* * *

See also: !=, !==, =, ~, ~~, isImmediate, isNonidentical

Guides: Comparison Functions

References:
_Lisp_
[1](https://www.lispworks.com/documentation/HyperSpec/Body/f_eq.htm#eq)
_Mathematica_
[1](https://reference.wolfram.com/language/ref/SameQ.html),
_Smalltalk_
5.3.1.2
