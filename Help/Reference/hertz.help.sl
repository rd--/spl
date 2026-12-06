# hertz

- _hertz(n)_

Answer a `Quantity` representing the number _n_ in hertz.
The hertz, symbol _Hz_, is the unit of frequency in the International System of Units (SI).

```
>>> let f = 440.0.hertz;
>>> (f.isQuantity, f.magnitude, f.unit)
(true, 440.0, 'hertz')
```

Use `inHertz` to retreive the magnitude,
also answer the inverse of a time value:

```
>>> 44.1.kilohertz.magnitude
44_100.0

>>> 44.1.kilohertz.inHertz
44_100.0

>>> (1.0 / 44100.0).seconds.inHertz
44_100.0
```

Quantities accept SI unit modifiers:

```
>>> 1.0.hertz.giga
Quantity(1_000_000_000.0, 'hertz')

>>> 1.0.gigahertz
Quantity(1_000_000_000.0, 'hertz')
```

* * *

See also: Frequency, Quantity, inHertz

Guides: Quantity Functions

References:
_W_
[1](https://en.wikipedia.org/wiki/Hertz)
[2](https://en.wikipedia.org/wiki/SI)
