# floatMin

- _floatMin(x)_

Answers the smallest positive number that may be represented as a `Float`.
This value is a _subnormal_ or _denormal_ number.

```
>>> system.floatMin
5.0E-324
```

This is much smaller that the smallest normal number,
which is:

```
>>> 2.0 ^ -1022
2.225E-308
```

* * *

See also: Float, epsilon, floatEpsilon, floatMax, one

Guides: Numerical Precision

References:
_W_
[1](https://en.wikipedia.org/wiki/Subnormal_number)
