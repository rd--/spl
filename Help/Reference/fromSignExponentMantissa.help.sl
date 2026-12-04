# fromSignExponentMantissa

- _fromSignExponentMantissa([s e m])_

Answer a `Float` reconstructed from the components of the Ieee 754 floating point representation.
The components are, in sequence, _sign_, _exponent_ and _mantissa_.
The reconstruction is _(-1 ^ sign) * (2 ^ exponent) * mantissa_.

```
>>> [0L -4L 1.968].fromSignExponentMantissa
0.123

>>> (-1L ^ 0L) * (2L ^ -4L) * 1.968
0.123
```

* * *

See also: Float, signExponentMantissa

Guides: Floating Point Functions
