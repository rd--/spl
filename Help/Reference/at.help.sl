# at

- _at(c, i)_

Answer the item associated with index or key _i_ in the collection _c_.

If the collection does not support indexing,
or if the index is not valid,
report an _error_.

All sequenceable collections,
including `List`,
are indexable,
the indices being the ordinal numbers from `one` up to the size of the collection:

```
>>> ['x' 'y'].at(1L)
'x'

>>> ['x' 'y'].at(2)
'y'
```

Invalid indices signal an `error`:

```
>>> {
>>> 	['x' 'y'].at(3.0)
>>> }.hasError
true
```

At `Range`:

```
>>> 3L:19L.at(15.0)
17L

>>> 3L + (1L * (15L - 1L))
17L
```

With secondary index:

```
>>> [1 2 3; 4 5 6].at(2).at(3)
6

>>> [1 2 3; 4 5 6].atPath([2 3])
6
```

All dictionaries, including `Record` and `Map`, are indexable.
At `Record`:

```
>>> (x: 1, y: 2).at('x')
1
```

At `Map`:

```
>>> Map['x' -> 1.0, 'y' -> 2.0].at('x')
1.0
```

At `Map`,
note that `Float` and `Integer` values are distinct keys:

```
>>> Map[1.0 -> 'x', 2.0 -> 'y'].at(1.0)
'x'

>>> Map[1L -> 'x', 2L -> 'y'].at(1L)
'x'

>>> Map[1.0 -> 'x', 2.0 -> 'y']
>>> .atIfAbsent(1L) { nil }
nil

>>> Map[1L -> 'x', 2L -> 'y']
>>> .atIfAbsent(1.0) { nil }
nil
```

A non-existing key signals an `error`:

```
>>> {
>>> 	(x: 1, y: 2).at('z')
>>> }.hasError
true
```

`String` is indexable:

```
>>> 'string'.at(3)
'r'
```

`IdentitySet` is not indexable:

```
>>> {
>>> 	IdentitySet[1 2 3].at(1)
>>> }.hasError
true
```

`Multiset` is not indexable:

```
>>> {
>>> 	Multiset([1 2 3], ==).at(1)
>>> }.hasError
true
```

There is `At Sytax` for accessing indexed values.

At `List`:

```
>>> let l = ['x', 'y'];
>>> l[1]
'x'
```

At `Record`:

```
>>> let d = (x: 1, y: 2);
>>> d['x']
1
```

With secondary index:

```
>>> let m = [1 2 3; 4 5 6; 7 8 9];
>>> (
>>> 	m[3][2],
>>> 	m.at(3).at(2),
>>> 	m.atPath([3 2])
>>> )
(8, 8, 8)
```

Collections may implement extended arity forms as required.

It is an error if the index is a collection:

```
>>> {
>>> 	['1' '2' '3'].at([1 2])
>>> }.hasError
true
```

It is an error if the index is of an invalid type:

```
>>> {
>>> 	[1 2 3].at('1')
>>> }.hasError
true
```

At `ByteArray`:

```
>>> ByteArray[1 3 5 7 9].at(3)
5L
```

* * *

See also: Indexable, atAll, atFold, atIfAbsent, atIfPresent, atIfPresentIfAbsent, atMod, atPath, atPin, atSymmetrical, atWrap, put, size

Guides: At Syntax, Indexing Functions, Property Read Syntax, Put Syntax

References:
_J_
[1](https://code.jsoftware.com/wiki/Vocabulary/curlylf#dyadic),
_Mathematica_
[1](https://reference.wolfram.com/language/ref/Part.html)
[2](https://reference.wolfram.com/language/ref/Lookup.html),
_Smalltalk_
5.7.2.2
5.7.8.4

Categories: Accessing
