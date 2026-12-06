# parseDecimalInteger

- _parseDecimalInteger(s, f/0)_

Answer the `Integer` value of the decimal integer indicated by the string _s_,
which must be in decimal notation.
If the string is not a decimal integer,
evaluate the else clause _f_ or signal an `error`.

```
>>> '23'.parseDecimalInteger
23L

>>> '16719231864812753'
>>> .parseDecimalInteger
16719231864812753L

>>> '20880467999847912034355032910567'
>>> .parseDecimalInteger
23L ^ 23L
```

Does not allow a zero fractional part:

```
>>> '23.0'.parseDecimalInteger { nil }
nil
```

Parses negative numbers,
a positive sign is also allowed:

```
>>> '-23'.parseDecimalInteger
-23L

>>> '+23'.parseDecimalInteger
23L
```

Cannot parse the empty string:

```
>>> ''.parseDecimalInteger { nil }
nil
```

Does not parse radix notation,
see `parseSmallInteger`,
with no else clause signals `error` on failure:

```
>>> {
>>> 	'10b9'.parseDecimalInteger
>>> }.hasError
true

>>> 10b9
2b1001
```

* * *

See also: asInteger, isDecimalIntegerString, parseDecimal, parseFloat, parseInteger, parseSmallInteger

Guides: Parsing Functions
