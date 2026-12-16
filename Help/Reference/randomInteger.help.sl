# randomInteger

- _randomInteger(r, [min max], ⍴)_

Random `Integer` number generator.
Generate an array of shape _⍴_ containing random large integers between _min_ and _max_.

If the range is within the range of `SmallInteger`,
the answer is equivalent to `randomSmallInteger` but the values are `Integer` values:

```
>>> Sfc32(36814)
>>> .randomInteger([1L 9L], [9L])
[5L 5L 9L 6L 8L 3L 9L 6L 9L]

>>> Sfc32(36814)
>>> .randomSmallInteger([1.0 9.0], [9L])
[5.0 5.0 9.0 6.0 8.0 3.0 9.0 6.0 9.0]
```

If not,
the answer is equivalent to `randomLargeInteger`,
which is implemented in terms of `randomByteArray` and `decodeInteger`:

```
>>> Sfc32(36814)
>>> .randomInteger(
>>> 	[1L, 2L ^ 99L],
>>> 	[1L]
>>> )
[
	115777880821482561199158557813L
]

>>> Sfc32(37914)
>>> .randomInteger(
>>> 	[2L ^ 98L, 2L ^ 99L],
>>> 	[3]
>>> )
[
	629038020770705179907744355227L
	617042161714087101872431446458L
	605496568649108732708844194715L
]
```

* * *

See also: randomByteArray, randomElement, randomLargeInteger, randomReal, randomSample, randomSmallInteger

Guides: Random Number Functions

References:
_Mathematica_
[1](https://reference.wolfram.com/language/ref/RandomInteger.html)

Categories: Random
