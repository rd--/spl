# synodicMonths

- _synodicMonths(n)_

Answer a `Quantity` of _n_ synodic months.
A synodic month is the average period of the Moon’s orbit with respect to the line joining the Sun and Earth.

At `Float` answer a `Quantity`:

```
>>> 1.0.synodicMonths
[
	29.0.days,
	12.0.hours,
	44.0.minutes,
	2.976.seconds
].sum

>>> 1.0.synodicMonths
Quantity(2551442.976, 'second')
```

* * *

See also: Duration, siderealMonths

Guides: Date and Time Functions

References:
_W_
[1](https://en.wikipedia.org/wiki/Lunar_month#Synodic_month)
