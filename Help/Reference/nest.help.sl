# nest

- _nest(x, k=2)_

Enclose the object _x_ in a `List` only if it is not a list.
Answers either a `List` of one place, holding _x_, or _x_.

```
>>> 1.nest
[1]

>>> [1].nest
[1]

>>> [1 2 3] + [4 5 6].nest
[5 7 9]

>>> 'x'.nest
['x']
```

The binary forms allows specifying a `depth` value _k_,
if the depth of _x_ is less than _k_, nest until the depth is _k_:

```
>>> 1.nest(2)
[1]

>>> [1].nest(2)
[1]

>>> 1.nest(3)
[[1]]

>>> [1].nest(3)
[[1]]
```

* * *

See also: enclose

Guides: List Functions

References:
_Apl_
[1](https://aplwiki.com/wiki/Nest)
