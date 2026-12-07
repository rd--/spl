# clamp

- _clamp(x, ⌊, ⌈)_

Clamps _x_ to the inclusive range _(⌊,⌈)_.

```
>>> 15.0.clamp(0.0, 10.0)
10.0

>>> max(0.0, min(15.0, 10.0))
10.0

>>> -5.0.clamp(0.0, 10.0)
0.0

>>> 5.0.clamp(0.0, 10.0)
5.0
```

Cf. `clip`:

```
>>> [-2.0 -1.0 0.0 1.0 2.0]
>>> .clip(-1.0, 1.0)
[-1.0 -1.0 0.0 1.0 1.0]
```

* * *

See also: clip, wrap

Guides: Mathematical Functions, Signal Processing Functions

References:
_W_
[1](https://en.wikipedia.org/wiki/Clamp_(function))
