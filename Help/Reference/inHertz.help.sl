# inHertz

- _inHertz(x)_

Answer a frequency in hertz from a frequency value _x_.

At `Quantity`:

```
>>> let x = Frequency(5.0);
>>> (x, x.inHertz)
(Quantity(5.0, 'hertz'), 5.0)

>>> let x = Time(1.0 / 5.0);
>>> (x, x.inHertz)
(Quantity(0.2, 'second'), 5)
```

Convert from `mel` to `hertz`:

```
>>> 549.64.mel.inHertz
440.0
```

It is an error if _x_ is not a time value:

```
>>> {
>>> 	5.0.inHertz
>>> }.hasError
true
```

There are equivalent methods for:

- `PlaneAngle`, `inRadians`
- `Time`, `inSeconds`
- `Length`, `inMetres`

* * *

See also: Frequency, Quantity, Time, inMetres, inRadians, inSeconds

Guides: Quantity Functions

Categories: Converting
