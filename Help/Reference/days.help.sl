# days

- _days(x)_

At `Float` answer a `Quantity` value:

```
>>> 2.0.days
Quantity(172800.0, 'second')

>>> 5.0.days
7200.0.minutes

>>> 3.0.days
(3.0 * 24.0).hours

>>> 21.0.days
3.0.weeks
```

At `Quantity`,
use `inDays` to answer the number of days:

```
>>> 3.0.weeks.inDays
21.0

>>> 12.0.hours.inDays
0.5
```

* * *

See also: Quantity, Time, hours, inSeconds, minutes, seconds, weeks

Guides: Date and Time Functions
