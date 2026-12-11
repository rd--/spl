# atOrNil

- _atOrNil(c, i)_

Answer the value in the collection _c_ at index _i_,
or `nil` if the index is invalid.

```
>>> [1 3 5 7 9].atOrNil(3)
5

>>> [1 3 5 7 9].atOrNil(11)
nil
```

C.f. `uncheckedAt`:

```
>>> [1 2 3 4 5].uncheckedAt('x')
nil
```

* * *

See also: Nil, at, atIfAbsent, atOrMissing, uncheckedAt

Guides: Indexing Functions
