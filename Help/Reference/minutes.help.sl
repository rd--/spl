# minutes

- _minutes(t)_

At `Float`,
answer a `Quantity` value:

```
>>> 9.0.minutes
Quantity(540.0, 'second')

>>> 5.0.minutes
(5.0 * 60.0).seconds
```

At `Quantity`,
use `inMinutes` to answer the number of minutes:

```
>>> 3.0.hours.inMinutes
180.0

>>> 2.0.days.inMinutes
2.0 * 24.0 * 60.0
```

* * *

See also: Quantity, hours, milliseconds, seconds

Guides: Date and Time Functions, Quantity Functions

References:
_Smalltalk_
5.8.2.12

Unicode: U+2032 ′Prime
