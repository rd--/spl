# Fraction

- _Fraction(n, d)_
- _Fraction([n, d])_

`Fraction` is a numerical `Type` that provides methods for working with fractions like 1/3 as a ratio of two integers.

Instance variables are:

- `numerator`: the number appearing before the fraction bar (above)
- `denominator`: the number appearing after the fraction bar (below)

Constructor:

```
>>> Fraction(1L, 3L)
1/3

>>> Fraction(1.0, 3.0)
1/3
```

A Fraction can be written using the literal syntax _1/3_:

```
>>> 1/3
Fraction(1, 3)
```

Zero and one:

```
>>> let a = 0/1;
>>> (a, a.isFraction, a.isZero)
(0/1, true, true)

>>> let a = 1/1;
>>> (a, a.isFraction, a.isOne)
(1/1, true, true)
```

Arithmetic is exact:

```
>>> let a = 31/10 - 1/1;
>>> let b = 11/10 - 1/1;
>>> let c = 21/1;
>>> a / b = c
true

>>> let a = (31.0 / 10.0) - 1.0;
>>> let b = (11.0 / 10.0) - 1.0;
>>> let c = 21.0;
>>> a / b = c
false
```

Fractions can be converted to floating point numbers:

```
>>> Float(3/4)
0.75

>>> Float(3/4)
0.75
```

Fractions and floats are comparable:

```
>>> 3/4 ~ 0.75
true

>>> 7/6 > 1.1
true
```

Fractions written using a literal syntax are `simplified` by construction:

```
>>> 2/4
1/2
```

The `Fraction` method reduces fractions on construction:

```
>>> Fraction(2, 4)
1/2

>>> Fraction([2 3], 3)
[2/3 1/1]

>>> Fraction(6, [4 3])
[3/2 2/1]
```

The `uncheckedFraction` method does not,
it assumes the fraction being specified is in reduced form,
and requires the arguments be `Integer` values:

```
>>> uncheckedFraction(2L, 3L)
>>> .numeratorDenominator
[2L 3L]

>>> uncheckedFraction(2L, 1L)
>>> .numeratorDenominator
[2L 1L]

>>> uncheckedFraction(2L, 0L)
>>> .numeratorDenominator
[2L 0L]
```

At `Fraction` is an alias for `divide`:

```
>>> Fraction(3/4, 5/6)
9/10

>>> Fraction(3/4, 0.5)
1.5
```

In this system Fractions may be integer valued numbers,
in the same way that `Complex` numbers may be real valued numbers.
Integers, however, are not fractions, and vice-versa:

```
>>> let a = [3/4 23/1 23];
>>> (
>>> 	a.collect(isIntegerValuedNumber/1),
>>> 	a.collect(isRational/1),
>>> 	a.collect(isFraction/1),
>>> 	a.collect(isInteger/1)
>>> )
(
	[false true true],
	[true true true],
	[true true false],
	[false false true]
)
```

A `Fraction` can be derived from a `Float` using `rationalize`:

```
>>> 1.0.pi.rationalize
355/113

>>> 6.75.rationalize
27/4

>>> 0.202898.rationalize
14/69

>>> 0.333333333333
>>> .rationalize
1/3

>>> 0.086957.rationalize
2/23
```

A tolerance may be specified:

```
>>> 1.0.pi
>>> .rationalize(0.01)
22/7

>>> 2.0.sqrt.exp
>>> .rationalize(0.0001)
218/53

>>> 702.0.centsToRatio
>>> .rationalize(0.0001)
3/2
```

Threads over lists:

```
>>> [0.25 0.5 0.75].rationalize
[1/4 1/2 3/4]
```

At negative numbers:

```
>>> -0.22047.rationalize
-28/127
```

The unary form maps over appropriately shaped arrays,
the inverse,
to within reduction,
is `numeratorDenominator`:

```
>>> Fraction[9 23]
9/23

>>> 9/23.numeratorDenominator
[9 23]

>>> Fraction[2 4; 7 21]
[1/2 1/3]

>>> [2/4 7/21].numeratorDenominator
[1 2; 1 3]

>>> Fraction[2 4; 7 21:; 3 5; 11 17]
[1/2 1/3; 3/5 11/17]

>>> [2/4 7/21; 3/5 11/17]
>>> .numeratorDenominator
[1 2; 1 3:; 3 5; 11 17]
```

Literal fractions are `normal` and have the following invariants:

- the denominator shall always greater than one
- the numerator and denominator shall never have common multiples

For instance:

```
>>> Fraction(3, -2)
Fraction(-3, 2)

>>> 8/6
Fraction(4, 3)
```

Fractions do not automatically simplify to integers:

```
>>> Fraction(2, 1)
>>> .isFraction
true

>>> 3/2 * 2
3/1

>>> 9L / 3L
3/1
```

A Fraction that does not conform to the above invariants could be the cause of undefined behavior and unexpected results.

The message `normal` obtains a normal Fraction.

Note that `Fraction` and `Integer` represent together the set of Rational numbers:

- `Integer` is a subset of rational (those which are whole numbers)
- `Fraction` is used for representing the complementary subset of rational (those which are not whole numbers)

`Integer` defines `/` to answer a `Fraction`:

```
>>> 2L / 3L
2/3
```

`Fraction` implements the ordinary mathematical operators:

```
>>> 2/3 + 4/3
2

>>> 2/3 * 3/4
1/2

>>> 5/3 - 1/2
7/6

>>> 2/3 ^ 5
32/243

>>> 64/63 * (9/8 ^ 2)
9/7

>>> 5/4 ^ 3/1
125/64
```

Operands may be collections:

```
>>> 5/4 * 3:7
[15/4 5 25/4 15/2 35/4]

>>> 5/4 / 3:7
[5/12 5/16 1/4 5/24 5/28]

>>> 5/4 ^ 3:7
[
	125/64 625/256 3125/1024
	15625/4096 78125/16384
]
```

A `Fraction` whose elements are of type `Float` will have odd behaviour for large components,
a `Fraction` whose elements are of type `Integer` will behave ordinarily.
The `Fraction` constructor constructs fractions with `Integer` components.

```
>>> let x = Fraction(2L ^ 55L, 2L);
>>> (x, x - 1L, x = (x - 1L))
(
	18014398509481984/1,
	18014398509481983/1,
	false
)
```

There are accessor methods for the `numerator` and `denominator`:

```
>>> let n = 22/7;
>>> (n.numerator, n.denominator)
(22L, 7L)
```

The `components` method answers a `List` of these:

```
>>> 22/7.components
[22 7]

>>> 22/7.numeratorDenominator
[22L 7L]
```

The letter `R` abbreviates `Fraction` (`R` for _rational_),
mirroring the literal syntax,
in the same manner that `J` abbreviates `Complex`.

```
>>> 3.R(7)
3R7

>>> 3.J(7)
3J7
```

With `List` operand:

```
>>> 1.R([2 3 4])
[1/2 1/3 1/4]
```

At `List`:

```
>>> [1 2 3].R([4 5 6])
[1/4 2/5 1/2]
```

Enter a rational number with large integers in the numerator and denominator:

```
>>> let n = 12379187391827398172389171L;
>>> let d = 12809812308120812038038101L;
>>> let r = Fraction(n, d);
>>> (r.numerator, r.denominator)
(
	12379187391827398172389171L,
	12809812308120812038038101L
)
```

Rational numbers are represented with the smallest possible positive denominator:

```
>>> 7/49
1/7
```

The store string of a Fraction is the literal notation:

```
>>> 22/7.storeString
'22/7'
```

The reciprocal of a `Fraction` is a `Fraction`:

```
>>> 22/7./
7/22
```

This is a close approximation to 2.sqrt:

```
>>> let f = { :r |
>>> 	let [x, y] = r.numeratorDenominator;
>>> 	(x ^ 2L + (2L * (y ^ 2L))).R(2L * x * y)
>>> };
>>> (
>>> 	f/1.iterate(3/2, 4L),
>>> 	f/1.iterate(3/2, 5L)
>>> )
(
	Fraction(
		886731088897,
		627013566048
	),
	Fraction(
		1572584048032918633353217L,
		1111984844349868137938112L
	)
)

>>> 886731088897 / 627013566048
2.sqrt
```

Fractions are numbers:

```
>>> 3/4.isNumber
true
```

Fractions are not immediate:

```
>>> 3/4.isImmediate
false
```

The denominator of a rational is positive:

```
>>> -3/4.denominator
4
```

The numerator and denominator of a rational are relatively prime:

```
>>> let x = system.nextRandomFloat;
>>> let r = x.rationalize;
>>> r.numerator.gcd(r.denominator)
1
```

`Fraction` threads over lists:

```
>>> Fraction([1 3 5], [3 5 7])
[1/3 3/5 5/7]
```

Sometimes `\` is defined as the operator form of `Fraction`:

```
>>> let \ = Fraction/2;
>>> (1 \ 3, [1 3 5] \ [3 5 7])
(1/3, [1/3 3/5 5/7])
```

A `Fraction` meeting a `Float`,
and vice-versa,
answers a `Float`:

```
>>> 1/3 * 0.333
0.111

>>> 0.333 * 1/3
0.111

>>> 1/3 / 0.333
1.001001

>>> 0.333 / 1/3
0.999
```

`Fraction` at not-a-number values is not a number:

```
>> Fraction(NaN, 1L)
NaN

>> Fraction(1L, NaN)
NaN

>> Fraction(NaN, NaN)
NaN
```

Operations with `NaN` answer `NaN`:

```
>> 1/3 * NaN
NaN

>> NaN * 1/3
NaN
```

Convert degrees/minutes/seconds to precise rational representation:

```
>>> 57 + 45/60 + 17/3600
207917/3600
```

A fifth plus a fourth equals an octave:

```
>>> 3/2 * 4/3
2/1
```

Print `String`:

```
>>> 23/17.printString
'23/17'

>>> 2088046799984791/2034355032910567
>>> .printString
'2088046799984791/2034355032910567'
```

`Fraction` answer `Infinity` if _d_ is zero,
see instead `uncheckedFraction`:

```
>>> 1/0
Infinity

>>> let a = 0/1;
>>> let b = uncheckedFraction(1, 0);
>>> mediant(a, b)
1/1
```

_Rationale_:
`Fraction` does not automatically simplify to `Integer`.
This makes the typing rules simpler to understand.
`divide` at both `Integer` and `Fraction` always answers a `Fraction`.

* * *

See also: Float, /, denominator, normalized, numerator, rationalize, reduced, uncheckedFraction

Guides: Fraction Functions, Fraction Syntax, Mathematical Functions, Numeric Types

References:
_Haskell_
[1](https://hackage.haskell.org/package/base/docs/Prelude.html#t:Rational),
_J_
[1](https://code.jsoftware.com/wiki/Vocabulary/xco),
_Mathematica_
[1](https://mathworld.wolfram.com/Fraction.html)
[2](https://reference.wolfram.com/language/ref/Rational.html),
_Smalltalk_
5.6.2.15
5.6.9.1,
_W_
[1](https://en.wikipedia.org/wiki/Fraction)
[2](https://en.wikipedia.org/wiki/Rational_number)
