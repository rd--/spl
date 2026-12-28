# dropFirst

- _dropFirst([x₁ x₂ …], n=1)_

Answer a copy of the sequence _x_ without the first _n_ items.
Alias for `allButFirst`.
Unlike `drop` requires there be at least _n_ items.

At `List`:

```
>>> [1 2 3 4 5].dropFirst
[2 3 4 5]

>>> [1 2 3 4 5].dropFirst(3)
[4 5]
```

At `Range`:

```
>>> 1:9.dropFirst(2)
3:9
```

At `String`:

```
>>> 'dropFirst'.dropFirst(4)
'First'
```

* * *

See also: allButFirst, drop, dropLast

Guides: List Functions

References:
_Swift_
[1](https://developer.apple.com/documentation/swift/array/dropfirst(_:))
