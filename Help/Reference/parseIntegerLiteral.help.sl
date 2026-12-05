# parseIntegerLiteral

- _parseIntegerLiteral(s, f/0)_

Answer the `Integer` value of the decimal integer held in the string _s_.
This parser requires a trailing letter "L",
either lower or upper case.
If the parse fails evaluate _f_,
or signal an error if _f_ is elided.

```
>>> '23L'.parseIntegerLiteral
23L

>>> '23l'.parseIntegerLiteral
23L
```

If the parse fails evaluate the else clause _f_,
or signal an `error`:

```
>>> '2.3'.parseIntegerLiteral { nil }
nil

>>> {
>>> 	'23X'.parseIntegerLiteral
>>> }.hasError
true
```

* * *

See also: Integer, parseDecimal, parseDecimalInteger, parseFraction, parseFloat, parseSmallInteger

Guides: Integer Functions, Parsing Functions
