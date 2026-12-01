# SortedList

- _SortedList([x₁ x₂ …], f/2)_

A `Type` holding a `List` where insertions (using `add` and `addAll`) maintain the list ordering,
which is specified by a sort function _f_ that is ordinarily `precedes`.
The `collection` method answers the underlying sorted list without copying.

```
>>> let l = SortedList([]);
>>> l.add!(3);
>>> l.add!(2);
>>> l.add!(1);
>>> l.sortedListToList
[1 2 3]
```

Use `add` and `addAll` to insert non-existing items:

```
>>> let c = SortedList();
>>> c.add!(1);
>>> c.add!(3);
>>> c.add!(5);
>>> c.add!(2);
>>> c.add!(4);
>>> c
SortedList[1 2 3 4 5]
```

`addAll` adds each item in turn,
`collection` answers the underlying sorted list without copying:

```
>>> let l = SortedList([5 1 6 4]);
>>> l.add!(2);
>>> l.addAll!([3 7]);
>>> l.collection
[1 2 3 4 5 6 7]
```

Remove item:

```
>>> let a = SortedList([1 2 3 4 5]);
>>> (a.collection, a.remove!(5))
([1 2 3 4], 5)
```

Count occurrences of an item:

```
>>> SortedList[
>>> 	1 2 2 3 3 3 4 4 4 4
>>> ].occurrencesOf(3)
3
```

Add `String` items to a `SortedList` and ask for the `middle` and `median` elements:

```
>>> let l = SortedList();
>>> l.add!('truite');
>>> l.add!('carpe');
>>> l.add!('porcinet');
>>> (l.middle, l.median)
('porcinet', 'porcinet')
```

Implements `++`:

```
>>> SortedList([1 3 5])
>>> ++ SortedList([2 4 6])
SortedList([1 2 3 4 5 6])
```

`Complex` does not implement `less` but does implement `compare`,
and hence `precedes`:

```
>>> SortedList(
>>> 	[2J2 1J1 0J0 -1J-1]
>>> ).collection
[-1J-1 0J0 1J1 2J2]
```

Compare for equality:

```
>>> let a = SortedList[1 2 3];
>>> let b = SortedList[3 2 1];
>>> (a = b, a ~ b)
(true, true)
```

At `List`,
`collection` fetches the uncopied sorted list:

```
>>> let x = [1 9 3 7 5];
>>> let y = SortedList(x);
>>> let z = y.collection;
>>> (z, x !== z)
([1 3 5 7 9], true)
```

Specifiy the sort block, here to maintain a list in reverse order:

```
>>> SortedList([1 9 3 7 5], >)
>>> .collection
[9 7 5 3 1]
```

At `IdentitySet`:

```
>>> IdentitySet[1 9 3 7 5]
>>> .SortedList
SortedList[1 3 5 7 9]
```

At `Range`:

```
>>> (10, 9 .. 1).SortedList
SortedList[1 2 3 4 5 6 7 8 9 10]
```

Mutating the `collection` breaks the sorted list:

```
>>> let a = SortedList[1 3 5 4 0];
>>> let b = a.collection;
>>> b[2] := -5;
>>> a.add!(2);
>>> List(a).isSorted
false
```

* * *

See also: List, add, addAll, sort, sorted

Guides: List Functions

References:
_Smalltalk_
5.7.1.9
5.7.17.10

Categories: Collection, Type
