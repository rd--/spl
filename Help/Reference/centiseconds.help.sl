# centiseconds

- _centiseconds(x)_

At `Float` answer a `Quantity` value:

```
>>> 1.0.centiseconds
Quantity(0.01, 'second')

>>> 18000.0.centiseconds
3.0.minutes
```

At `Quantity`,
use `inCentiseconds` to answer the number of centiseconds:

```
>>> 5.0.minutes.inCentiseconds
3000.0

>>> 3.0.hours.inCentiseconds
3.0 * 60.0 * 60.0 * 10.0
```

* * *

See also: Quantity, hours, inSeconds, milliseconds, minutes, seconds

Guides: Date and Time Functions, Quantity Functions
