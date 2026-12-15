# atKey

- _atKey(d, k)_

Answer the value associated with the key _k_ in the dictionary-like object _d_.

At `Map`:

```
>>> Map[1 -> 2, 3 -> 4]
>>> .atKey(3)
4
```

At `Dictionary`:

```
>>> Dictionary[1 -> 2, 3 -> 4]
>>> .atKey(3)
4
```

At an association `List`:

```
>>> [1 -> 2, 3 -> 4]
>>> .atKey(3)
4
```

* * *

See also: Dictionary, at, atIndex

Guides: Dictionary Functions
