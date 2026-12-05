# hours

- _hours(t)_

At `Float` answer a `Quantity` value:

```
>>> 3.0.hours
Quantity(3.0 * 60.0 * 60.0, 'second')

>>> 3.0.hours
180.0.minutes
```

At `Quantity`,
use `inHours` to answer the number of hours:

```
>>> (3.0 * 60.0 * 60.0).seconds.inHours
3.0

>>> 180.0.minutes.inHours
3.0

>>> 45.0.minutes.inHours
0.75

>>> 3.0.days.inHours
72.0
```

* * *

See also: Quantity, milliseconds, minutes, seconds

Guides: Date and Time Functions, Quantity Functions

References:
_Smalltalk_
5.8.2.11
