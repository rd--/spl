# seconds

- _seconds(t)_

At `Float`,
answer a `Quantity` value holding _t_ seconds:

```
>>> 3.0.seconds
Quantity(3.0, 'second')

>>> 180.0.seconds
3.0.minutes
```

At `Quantity`,
use `inSeconds` to answer the number of seconds:

```
>>> 3.0.hours.inSeconds
10800.0

>>> 3.0.minutes.inSeconds
180.0

>>> 365.25.days.inSeconds
31557600.0
```

* * *

See also: Quantity, hours, inSeconds, milliseconds, minutes

Guides: Date and Time Functions, Quantity Functions

References:
_Smalltalk_
5.8.2.17

Unicode: U+2033 ″Double Prime
