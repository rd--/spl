# milliseconds

- _milliseconds(t)_

At `Float`,
construct a `Quantity` value holding _t_ milliseconds:

```
>>> 5.0.milliseconds
Quantity(0.005, 'second')

>>> 180000.0.milliseconds
3.0.minutes
```

At `Quantity`,
use `inMilliseconds` to answer the number of milliseconds:

```
>>> 5.0.minutes.inMilliseconds
300000.0

>>> 3.0.hours.inMilliseconds
3.0 * 60.0 * 60.0 * 1000.0
```

* * *

See also: Quantity, hours, inSeconds, minutes, seconds

Guides: Date and Time Functions, Quantity Functions
