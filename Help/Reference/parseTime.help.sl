# parseTime

- _parseTime(s, f/0)_

Parse the string _s_ as a `Quantity` value.
A string parser that recognizes a subset of the ISO-8601 specification,
specifically _hh:mm:ss.sss_.

```
>>> '10:41:00.001'
>>> .parseTime
Quantity(38460.001, 'second')

>>> (10 * 60 * 60) + (41 * 60) + 0.001
38460.001

>>> Quantity(38460.001, 'second')
>>> .timeString
'10:41:00.001'
```

The fractional part of seconds can be elided:

```
>>> '07:50:53'
>>> .parseTime
Quantity(28253.0, 'second')

>>> (7 * 60 * 60) + (50 * 60) + 53
28253

>>> Quantity(28253.0, 'second')
>>> .timeString
'07:50:53.000'
```

On parser failure:

```
>>> '09:46'.parseTime { nil }
nil

>>> {
>>> 	'09:46'.parseTime
>>> }.hasError
true
```

_Rationale_:
The `Quantity` type can represent any quantity of time in seconds.
The ISO-8601 time notation can only represent time up to twenty four hours.

* * *

See also: Date, Qunatity, Time, parseDate, parseDateAndTime, parseDuration, timeString

Guides: Date and Time Functions, Parsing Functions

References:
_W_
[1](https://en.wikipedia.org/wiki/ISO_8601)
