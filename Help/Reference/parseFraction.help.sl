# parseFraction

- _parseFraction(s, f/0, r='/')_

Answer the `Fraction` represented by the string _s_,
using a solidus to delimit the numerator and denominator,
else evaluate the else clause _f_ or signal an `error`.

Parse fraction:

```
>>> '3/4'.parseFraction
3/4
```

Parse large fractions:

```
>>> '18014398509481983/23'.parseFraction
2L ^ 54L - 1L / 23L
```

In the ternary case the separator character _r_ may be specified.
Parse fraction written with a colon as separator:

```
>>> '3:4'.parseFraction({ nil }, ':')
3/4

>>> '3R4'.parseFraction({ nil }, 'R')
3/4

>>> '3r4'.parseFraction({ nil }, 'r')
3/4

>>> '3/4'.parseFraction({ nil }, '/')
3/4
```

Signal an `error` if the string _s_ is not a fraction:

```
>>> '3'.parseFraction { nil }
nil

>>> '3.0'.parseFraction { nil }
nil

>>> '3.141'.parseFraction { nil }
nil

>>> {
>>> 	'3.141'.parseFraction
>>> }.hasError
true
```

To parse a fraction stored in a `Record` value use `recordToFraction`:

```
>>> (numerator: 2, denominator: 3)
>>> .recordToFraction
2/3

>>> 2/3.fractionToRecord
(numerator: 2, denominator: 3)
```

* * *

See also: Fraction, parseDecimal, parseInteger, parseFloat, parseSmallInteger

Guides: Fraction Functions, Parsing Functions
