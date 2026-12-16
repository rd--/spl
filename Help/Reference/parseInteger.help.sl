# parseInteger

- _parseInteger(s, b=10, f/0)_

Answer the `Integer` value of the base _b_ integer held in the string _s_.
If the parse fails evaluate _f_,
or signal an error if _f_ is elided.

```
>>> '23'.parseInteger
23L

>>> '16719231864812753'
>>> .parseInteger
16719231864812753L

>>> '20880467999847912034355032910567'
>>> .parseInteger
23L ^ 23L
```

Specify radix:

```
>>> '100'.parseInteger(10)
100

>>> '100'.parseInteger(16)
256
```

Radix of two:

```
>>> '101100111000'.parseInteger(2L)
2872L

>>> 2872L.integerString(2L)
'101100111000'
```

If the parse fails evaluate the else clause _f_,
or signal an `error`:

```
>>> '2.3'.parseInteger(10) { nil }
nil

>>> {
>>> 	'23X'.parseInteger
>>> }.hasError
true
```

* * *

See also: Integer, integerString, parseDecimal, parseDecimalInteger, parseFloat, parseFraction, parseSmallInteger

Guides: Integer Functions, Parsing Functions
