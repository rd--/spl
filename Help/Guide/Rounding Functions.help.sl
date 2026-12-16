# Rounding Functions

- `ceiling`
- `floor`
- `round`
- `truncate`

```
>>> let x = -4.3;
>>> (
>>> 	x.floor, x.ceiling,
>>> 	x.truncate, x.round
>>> )
(-5, -4, -4, -4)

>>> let x = 3.5;
>>> (
>>> 	x.floor, x.ceiling,
>>> 	x.truncate, x.round
>>> )
(3, 4, 3, 4)
```

Specific Roundings:

- `roundUp`
- `roundDown`
- `roundTiesEven`
- `roundTowardsZero`

Number Parts:

- `integerPart`
- `fractionalPart`

Collective Rounding:

- `roundedPercentageAllocation`

Power Rounding:

- `nextPowerOfTwo`
- `previousPowerOfTwo`

* * *

Guides: Division Functions, Mathematical Functions

References:
_Mathematica_
[1](https://mathworld.wolfram.com/Rounding.html)
[2](https://mathworld.wolfram.com/NearestIntegerFunction.html),
_W_
[1](https://en.wikipedia.org/wiki/Rounding)
