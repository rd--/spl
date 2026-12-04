# isSmallIntegerValuedNumber

- _isSmallIntegerValuedNumber(x)_

Answers `true` if the value _x_ can be accurately represented as a small integer.

At `Integer`:

```
>>> 23L.isSmallIntegerValuedNumber
true

>>> let x = (2L ^ 54L);
>>> (
>>> 	x.isInteger,
>>> 	x.isSmallIntegerValuedNumber
>>> )
(true, false)
```

At `Decimal`:

```
>>> 3.000D.isSmallIntegerValuedNumber
true

>>> 3.141D.isSmallIntegerValuedNumber
false

>>> 9904578032905937D
>>> .isSmallIntegerValuedNumber
false
```

At `Fraction`:

```
>>> let x = 23/1;
>>> (
>>> 	x.isIntegerValuedNumber,
>>> 	x.isSmallIntegerValuedNumber
>>> )
(true, true)

>>> let x = 9904578032905937/1;
>>> (
>>> 	x.isIntegerValuedNumber,
>>> 	x.isSmallIntegerValuedNumber
>>> )
(true, false)

>>> let x = 23/7;
>>> (
>>> 	x.isIntegerValuedNumber,
>>> 	x.isSmallIntegerValuedNumber
>>> )
(false, false)
```

* * *

See also: Float, isFloat, isInteger, isIntegerValuedNumber, isSmallInteger

Guides: Small Integers
