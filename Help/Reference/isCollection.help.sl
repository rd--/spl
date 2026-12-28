# isCollection

- _isCollection(x)_

Answer `true` if the object _x_ implements the `Collection` trait,
understanding the collection messages such as `size` and `do`,
else `false`.

At `List`:

```
>>> [1 2 3].isCollection
true
```


At `Range`:

```
>>> 1:3.isCollection
true
```

At `Record`:

```
>>> (x: 1, y: 2, z: 3).isCollection
true
```

At `Float`:

```
>>> 3.141.isCollection
false
```

At `Complex`:

```
>>> 3J4.isCollection
false
```

The opposite predicate is `isAtom`.

* * *

See also: Collection, collect, do, isAtom, size, species

Guides: Collection Functions, Predicate Functions
