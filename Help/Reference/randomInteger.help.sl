# randomInteger

- _randomInteger(r, [min max], ⍴)_

Random `Integer` number generator.
Generate an array of shape _⍴_ containing random large integers between _min_ and _max_.

At `Integer`:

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

See also: randomByteArray, randomElement, randomReal, randomSample, randomSmallInteger

Guides: Random Number Functions

References:
_Mathematica_
[1](https://reference.wolfram.com/language/ref/RandomInteger.html)

Categories: Random
