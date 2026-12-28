# Complex

- _Complex(a, b)_
- _Complex([a, b])_

A `Type` representing a complex number with the specified `real` and `imaginary` parts, _a+bi_.

At scalars:

```
>>> Complex(1, 2)
1J2

>>> Complex(1.2, 3.4)
1.2J3.4
```

If either _a_ or _b_ is not a number answers not a number:

```
>> Complex(NaN, 0)
NaN

>> Complex(0, NaN)
NaN

>> Complex(NaN, NaN)
NaN
```

Divide by zero:

```
>> 0J0 / 0
NaN

>> 0J0 / 0J0
NaN

>> 0.0 / 0J0
NaN
```

Threads overs lists:

```
>>> Complex(1:5, 5:9)
[1J5 2J6 3J7 4J8 5J9]

>>> Complex(1:5, 6)
[1J6 2J6 3J6 4J6 5J6]

>>> Complex(1, 2:6)
[1J2 1J3 1J4 1J5 1J6]

>>> Complex(1, [2 NaN 4])
>>> .deleteMissing
[1J2 1J4]
```

There is a literal syntax:

```
>>> 1J5
Complex(1, 5)

>>> 1I
0J1

>>> 0J1 * 0J1
-1J0
```

The unary form maps over appropriately shaped arrays,
the inverse is `realImaginary`:

```
>>> Complex[1 2]
1J2

>>> 1J2.realImaginary
[1 2]

>>> Complex[1 2; 3 4]
[1J2 3J4]

>>> [1J2 3J4].realImaginary
[1 2; 3 4]

>>> Complex[1 2; 3 4:; 5 6; 7 8]
[1J2 3J4; 5J6 7J8]

>>> [1J2 3J4; 5J6 7J8].realImaginary
[1 2; 3 4:; 5 6; 7 8]
```

`realToComplex` answer a `Complex` number with an imaginary part of `zero`,
the inverse is `real`:

```
>>> 1.realToComplex
1J0

>>> 1J0.real
1
```

Note that `realToComplex` of `NaN` answers `NaN`:

```
>> NaN.realToComplex
NaN
```

Threads over lists:

```
>>> [1 2 3].realToComplex
[1J0 2J0 3J0]

>>> [1J0 2J0 3J0].real
[1 2 3]
```

`Complex` implements `*`, `/`, `+`, `-` and `^`:

```
>>> 1J2 * 2J-3
8J1

>>> 1J2 / 1J-2
-0.6J0.8

>>> 1J2 + 1J-2
2J0

>>> -3J2 - 5J-1
-8J3

>>> -1J2 ^ 1J1
-0.27910J0.08708
```

`Complex` adapts to non-`Complex` operands, and vice-versa:

```
>>> -1J2 ^ 2
-3J-4

>>> -1J2 ^ 2.5
2.72962J-6.96066

>>> 3 * 2J-5
6J-15

>>> 3 * (2J-5 ^ 2)
-63J-60

>>> 3 * (2J-5 ^ -1)
0.20690J0.51724
```

Combinations of operands of different types:

```
>>> 2 * 1J-1
2J-2

>>> 2J3 - 1
1J3

>>> 1J2 + 0.5
1.5J2

>>> 2J3 - 0J0.5
2J2.5

>>> 0.75 * 1J2
0.75J1.5

>>> 2J3 / 2
1J1.5

>>> 1J-3 / 2J2
-0.5J-1

>>> 0J2 ^ 2
-4J0
```

Adapts elementwise:

```
>>> let a = [1J2 1J3 1J4 1J5 1J6];
>>> let b = a * 0.5;
>>> (b, b = (0.5 * a))
([0.5J1 0.5J1.5 0.5J2 0.5J2.5 0.5J3], true)
```

`Complex` with integer components:

```
>>> Complex(1.0, 2.5)
1.0J2.5

>>> -1J2 ^ 2
-3J-4

>>> 0J1 * 0.5J0
0J0.5

>>> Complex[-1 2; 3 -4; 0 1] * 0.5
[-0.5J1 1.5J-2 0J0.5]
```

`real` & `imaginary` & `realImaginary` answer the components:

```
>>> 1J2.real
1

>>> 1J2.imaginary
2

>>> 1J2.realImaginary
[1 2]
```

`conjugate` negates the imaginary part:

```
>>> 1J2.conjugate
1J-2
```

`abs` (absolute value) answers the distance from zero:

```
>>> 1J2.abs
2.23607
```

`absSquare` answers the square of the absolute value:

```
>>> 1J2.absSquare
5
```

`arg` answers the phase angle in radians:

```
>>> 1J2.arg
1.10715
```

Standard functions:

```
>>> 0J1.sqrt
0.70711J0.70711

>>> 1J2.sqrt
1.27202J0.78615

>>> 1J2.cos
2.03272J-3.05190

>>> 1J2.exp
-1.13120J2.47173

>>> 1J2.sinh
-0.48906J1.40312
```

The `printString` of a `Complex` number is the literal notation:

```
>>> 1J2.printString
'1.0J2.0'
```

The `storeString` of a `Complex` number is the constructor notation:

```
>>> 1J2.storeString
'Complex(1.0, 2.0)'
```

Use `real` and `imaginary` to extract parts of `Complex` numbers:

```
>>> let c = 1J2;
>>> (c.real, c.imaginary)
(1, 2)
```

The `components` method answers a two `List` of the real and imaginary components:

```
>>> 1J2.components
[1 2]

>>> 1J2.realImaginary
[1 2]
```

Convert a list of two places to a complex number:

```
>>> Complex[1 2]
1J2

>>> [1 2].listToComplex
1J2
```

The `isRealValuedNumber` predicate answers `true` if the imaginary part is `zero`,
or if the number is not a `Complex` number:

```
>>> 1J0.isRealValuedNumber
true

>>> 0J1.isRealValuedNumber
false

>>> 23.isRealValuedNumber
true

>>> 1/3.isRealValuedNumber
true

>>> 3.141.isRealValuedNumber
true

>>> 23L.isRealValuedNumber
true
```

`Complex` implements `Compare` but not `Magnitude`:

```
>>> 1J1 <| 2J2
true

>>> {
>>> 	1J1 > 2J2
>>> }.hasError
true
```

A complex number with a zero imaginary part is equatable with a real number:

```
>>> 3J0 = 3
true

>>> 3J0 ~ 3.0001
true
```

The matrix form of a complex number:

```
>>> let a = 1J2;
>>> let b = a.matrixForm;
>>> (
>>> 	b,
>>> 	a.absSquare,
>>> 	b.determinant,
>>> 	a.conjugate.matrixForm,
>>> 	b.transpose
>>> )
(
	[1 -2; 2 1],
	5,
	5,
	[1 2; -2 1],
	[1 2; -2 1]
)
```

Traits implemented by `Complex`:

```
>>> system.typeLookup('Complex')
>>> .traitNameList
>>> .sort!
[
	'@Compare'
	'@Copy'
	'@Equal'
	'@Number'
	'@Object'
	'@Store'
]
```

* * *

See also: EisensteinInteger, Float, Float, Integer, Number, Polar, abs, absArg, arg, conjugate, i, imaginary, isGaussianInteger, j, real

Guides: Complex Number Functions

References:
_Apl_
[1](https://aplwiki.com/wiki/Complex_number),
_Julia_
[1](https://docs.julialang.org/en/v1/manual/complex-and-rational-numbers/),
_Mathematica_
[1](https://mathworld.wolfram.com/ComplexNumber.html)
[2](https://reference.wolfram.com/language/ref/Complex.html),
_Python_
[1](https://docs.python.org/3/builtins/functions.html#complex),
_W_
[1](https://en.wikipedia.org/wiki/Complex_number)

Categories: Math, Numeric, Type
