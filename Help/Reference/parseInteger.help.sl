# parseInteger

- _parseInteger(s, f/0)_

Answer the `Integer` value of the decimal integer held in the string _s_.
The parser allows, but does not require, a trailing letter "L",
either lower or upper case.
If the parse fails evaluate _f_,
or signal an error if _f_ is elided.

```
>>> '23L'.parseInteger
23L

>>> '23l'.parseInteger
23L

>>> '23'.parseInteger
23L

>>> '16719231864812753'
>>> .parseInteger
16719231864812753L

>>> '20880467999847912034355032910567'
>>> .parseInteger
23L ^ 23L
```

If the parse fails evaluate the else clause _f_,
or signal an `error`:

```
>>> '2.3'.parseInteger { nil }
nil

>>> {
>>> 	'23X'.parseInteger
>>> }.hasError
true
```

* * *

See also: Integer, parseDecimal, parseFraction, parseNumber, parseSmallInteger

Guides: Integer Functions, Parsing Functions
