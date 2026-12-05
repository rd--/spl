# uncheckedAt

- _uncheckedAt(c, i)_

Unchecked lookup of the collection _c_ at the index _i_.
In general answers `nil` for invalid indices,
however the behaviour is undefined.

Lookup and existing index:

```
>>> [1.0 3.0 5.0 7.0 9.0]
>>> .uncheckedAt(3.0)
5.0

>>> (x: 1.0, y: 2.0, z: 3.0)
>>> .uncheckedAt('x')
1.0

>>> Map[1.0 -> 'x', 2.0 -> 'y', 3.0 -> 'z']
>>> .uncheckedAt(3.0)
'z'
```

Out of bounds indices answer `nil`:

```
>>> [1.0 3.0 5.0 7.0 9.0]
>>> .uncheckedAt(13.0)
nil

>>> (x: 1.0, y: 2.0, z: 3.0)
>>> .uncheckedAt('u')
nil

>>> Map[1.0 -> 'x', 2.0 -> 'y', 3.0 -> 'z']
>>> .uncheckedAt(0.0)
nil
```

At `List`,
non-integer numeric indices answer `nil`:

```
>>> [1.0 .. 9.0].uncheckedAt(1.0.pi)
nil
```

At `List`,
non-numeric indices signal errors:

```
>>> {
>>> 	[1.0 .. 9.0].uncheckedAt('x')
>>> }.hasError
true
```

* * *

See also: at, uncheckedPut

Guides: Slot Access Syntax

Categories: Accessing
