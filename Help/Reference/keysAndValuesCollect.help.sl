# keysAndValuesCollect

- _keysAndValuesCollect(d, f/2)_

Collect over the keys and values of the dictionary _d_ using the function _f_.
Like `keysAndValuesDo` except that the answers are collected into a new dictionary.

At `Record`:

```
>>> (x: 1, y: 2, z: 3)
>>> .keysAndValuesCollect { :key :value |
>>> 	value -> key
>>> }
(x: 1 -> 'x', y: 2 -> 'y', z: 3 -> 'z')
```

* * *

See also: collect, do, keysAndValuesDo, withIndexCollect

Guides: Dictionary Functions

References:
_Julia_
[1](https://docs.julialang.org/en/v1/base/iterators/#Base.Iterators.enumerate),
_Mathematica_
[1](https://reference.wolfram.com/language/ref/KeyValueMap.html)

Categories: Enumerating
