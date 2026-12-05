# Number

- _Number(x)_

`Number` is a `Trait` for numerical values:

The `Number` function answers _x_ if it is a number, else error.

In the `Number` case answer `identity`:

```
>>> Number(23L)
23L

>>> Number(23.0)
23.0

>>> Number(1.0.pi)
1.0.pi
```

To convert a `Boolean` use `boole`:

```
>>> false.boole
0L

>>> true.boole
1L
```

To convert a `String` use `parseFloat` or `parseInteger`:

```
>>> '23'.parseFloat
23.0

>>> '3.141'.parseFloat
3.141

>>> '23'.parseInteger
23L
```

Threads over lists:

```
>>> [1 2.3 4J5].Number
[1 2.3 4J5]
```

`Number` is a `Trait`:

```
>>> system
>>> .traitDictionary['@Number']
>>> .isTrait
true
```

Methods for arithmetic:

- `abs`
- `divide`, `/`
- `mod`, `%`
- `negate`, `negate`
- `plus`, `+`
- `quotient`, `//`
- `reciprocal`, `/`
- `remainder`, `\\`
- `subtract`, `-`
- `times`, `*`

Methods implementing mathematical functions:

- `power`, `^`
- `exp`
- `floorLog`
- `log`
- `raisedToInteger`
- `sqrt`
- `square`

Methods for testing:

- `isEven`
- `isOdd`
- `isNegative`
- `isNonNegative`
- `isPositive`
- `isZero`
- `sign`

Methods for truncating and rounding:

- `ceiling`
- `floor`
- `truncate`
- `round`
- `roundUp`

Methods for trigonometry:

- `sin`
- `cos`
- `tan`
- `sinDegrees`
- `cosDegrees`
- `arcSin`
- `arcCos`
- `arcTan`
- `degreesToRadians`
- `radiansToDegrees`

Types implementing `Number`:

```
>>> system
>>> .traitTypes('@Number')
>>> .sort!
[
	'Complex'
	'Decimal'
	'Float'
	'Fraction'
	'Integer'
	'Interval'
	'Quaternion'
	'Residue'
	'Symbol'
	'SymbolicExpression'
	'Ugen'
]
```

* * *

See also: Integer

Guides: Mathematical Functions, Number Functions

References:
_Smalltalk_
5.6.2

Categories: Numeric, Trait
