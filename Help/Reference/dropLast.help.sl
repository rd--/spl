# dropLast

- _dropLast([x₁ x₂ …], n=1)_

Answer a copy of the sequence _x_ without the last _n_ items.
Alias for `allButFirst`.

At `List`:

```
>>> [1 2 3 4 5].dropLast
[1 2 3 4]

>>> [1 2 3 4 5].dropLast(3)
[1 2]
```

At `Range`:

```
>>> 1:9.dropLast(2)
1:7
```

At `String`:

```
>>> 'dropLast'.dropLast(4)
'drop'
```

* * *

See also: allButFirst, drop, dropFirst

Guides: List Functions

References:
_Swift_
[1](https://developer.apple.com/documentation/swift/array/droplast(_:))
