# isFractionString

- _isFractionString(s)_

Answer true if the string _s_ would be parsed as a `Fraction` by `parseFraction`.

```
>>> '3/4'.isFractionString
true

>>> '-3/4'.isFractionString
true

>>> '+3/4'.isFractionString
true
```

The sign must be at the numerator:

```
>>> '3/-4'.isFractionString
false

>>> '3/+4'.isFractionString
false
```

The separator must be a solidus:

```
>>> '3R4'.isFractionString
false

>>> '3r4'.isFractionString
false

>>> '3:4'.isFractionString
false
```

* * *

See also: Fraction, parseFraction

Guides: Parsing Functions, Predicate Functions, String Functions

References:
_W_
[1](https://en.wikipedia.org/wiki/Fraction)
