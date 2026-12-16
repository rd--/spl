# SortedSet

- _SortedSet([x₁ x₂ …])_

`SortedSet` is a `Type` representing a set ordered according to `precedes`,
where the comparison operator is `=`.

The empty set constructor,
also a `SortedSet` from an empty list:

```
>>> SortedSet()
>>> .size
0

>>> SortedSet[]
>>> .size
0
```

Set predicates:

```
>>> SortedSet()
>>> .isSortedSet
true

>>> SortedSet()
>>> .isSet
true
```

Use `add` and `addAll` to insert non-existing items:

```
>>> let c = SortedSet();
>>> c.add!(1);
>>> c.add!(3);
>>> c.add!(5);
>>> c.add!(2);
>>> c.add!(4);
>>> c
SortedSet[1 2 3 4 5]
```

Use `include` to insert possibly existing items,
use `remove` to remove items:

```
>>> let c = SortedSet[1 3 5];
>>> c.include!(2);
>>> c.include!(5);
>>> c.remove!(5);
>>> c
SortedSet[1 2 3]
```

Generate _n_ positive integers less than _m_ and construct a sorted set:

```
>>> let m = 1000L;
>>> let n = 3000L;
>>> SortedSet(
>>> 	Sfc32(325671)
>>> 	.randomInteger([1L m], [n])
>>> ).size
944L
```

Sorted sets are collections:

```
>>> SortedSet[3 2 1]
>>> .collect(square/1)
SortedSet[1 4 9]

>>> SortedSet[3 2 1].square
SortedSet[1 4 9]
```

Sorted sets have the expected mathematical behavior in relation to scalars:

```
>>> SortedSet[3 2 1] * 5
SortedSet[5 10 15]

>>> 15 / SortedSet[3 2 1]
SortedSet[5/1 15/2 15/1]
```

A sorted set of strings:

```
>>> ['list' 'kind' 'words' 'of' 'a' 'kind']
>>> .SortedSet
>>> .List
['a' 'kind' 'list' 'of' 'words']
```

`SortedSet` requires than items be comparable:

```
>>> SortedSet[1 2L 3 4L 5]
>>> .minMax
[1 5]

>>> {
>>> 	SortedSet['1' 2 '3' 4 '5']
>>> }.hasError
true
```

Traits implemented by `SortedSet`:

```
>>> system.typeLookup('SortedSet')
>>> .traitNameList
>>> .sort!
[
	'@Add'
	'@Collection'
	'@Copy'
	'@Do'
	'@Equal'
	'@New'
	'@Object'
	'@Remove'
	'@Set'
	'@Store'
]
```

* * *

See also: IdentitySet, Set, SortedList, UnsortedSet

Guides: Set Functions, Set Syntax
