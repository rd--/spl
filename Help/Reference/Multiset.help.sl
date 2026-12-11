# Multiset

- _Multiset([x₁ x₂ …], f/2)_
- _Multiset({c₁→i₁, c₂→i₂, …})_

`Multiset` is a `Type` holding an unordered collection of possibly duplicated elements,
also called a _bag_.
The equality predicate _f_ determines the type of the underlying dictionary structure,
and must be either `=` or `==`.
If _f_ is elided it is taken to be `=`.

The empty multiset:

```
>>> Multiset([], ==)
>>> .size
0L
```

At `List`:

```
>>> Multiset([1 2 3], ==)
>>> .items
[1 2 3]

>>> Multiset([1 1 1 2 2 3], ==)
>>> .sortedElements
[1 -> 3, 2 -> 2, 3 -> 1]

>>> Multiset([1 1 1 3 3 5], ==)
>>> .sortedCounts
[3 -> 1, 2 -> 3, 1 -> 5]

>>> Multiset[1 1 1 3 3 5]
>>> .sortedElements
[1 -> 3, 3 -> 2, 5 -> 1]
```

At `Map`:

```
>>> Multiset(
>>> 	Map['x' -> 3, 'y' -> 2, 'z' -> 1]
>>> ).sortedElements
['x' -> 3, 'y' -> 2, 'z' -> 1]
```

At `Dictionary`:

```
>>> Multiset(
>>> 	Dictionary['x' -> 3, 'y' -> 2, 'z' -> 1]
>>> ).sortedElements
['x' -> 3, 'y' -> 2, 'z' -> 1]
```

`Multiset` collates elements according the provided comparator:

```
>>> let a = [1 1 1 3 3 5];
>>> let b = Multiset(a, ==);
>>> let c = Set(b, ==);
>>> (
>>> 	a.size,
>>> 	b.size,
>>> 	c.size,
>>> 	List(b)
>>> )
(6, 6, 3, a)
```

To get the elements as a `List` of `Association` values,
use `sortedCounts` or `sortedElements`:

```
>>> let a = Multiset([1 1 1 3 3 5], ==);
>>> (
>>> 	a.sortedCounts,
>>> 	a.sortedElements
>>> )
(
	[3 -> 1, 2 -> 3, 1 -> 5],
	[1 -> 3, 3 -> 2, 5 -> 1]
)
```

To get the elements as a `Map` or `Dictionary`,
use `valuesAndCounts`:

```
>>> Multiset([1 1 1 3 3 5], ==)
>>> .valuesAndCounts
Map[1 -> 3, 3 -> 2, 5 -> 1]

>>> Multiset([1 1 1 3 3 5], =)
>>> .valuesAndCounts
Dictionary[1 -> 3, 3 -> 2, 5 -> 1]
```

To get the elements as a two column matrix,
use `elementsAndCounts`:

```
>>> Multiset([1 1 1 3 3 5], ==)
>>> .elementsAndCounts
[1 3; 3 2; 5 1]
```

To count the occurences of an item,
also called the _multiplicity_,
use `occurrencesOf`:

```
>>> Multiset([1 1 1 3 3 5], ==)
>>> .occurrencesOf(3)
2
```

The `size`,
also called the _cardinality_,
of a `Multiset` is the `sum` of the counts:

```
>>> Multiset([1 1 1 3 3 5], ==)
>>> .size
3 + 2 + 1
```

To add an element to a `Multiset` use `add` or `addWithOccurrences`:

```
>>> let a = Multiset([1 1 1], ==);
>>> a.addWithOccurrences!(3, 2);
>>> a.add!(5);
>>> a.sortedElements
[1 -> 3, 3 -> 2, 5 -> 1]
```

To remove an element from a `Multiset` use `remove`:

```
>>> let a = Multiset([1 1 1 3 3 5], ==);
>>> a.remove!(1);
>>> a.remove!(3);
>>> a.remove!(5);
>>> a.sortedElements
[1 -> 2, 3 -> 1]
```

Compare for equality:

```
>>> let a = Multiset([1 1 1 3 3 5], ==);
>>> let b = Multiset([1 3 5 1 3 1], ==);
>>> a = b
true
```

Store string:

```
>> Multiset([1.0 1.0 1.0 2.0 3.0 3.0], ==)
>> .storeString
Multiset(
	Map(
		[[1.0, 3L], [2.0, 1L], [3.0, 2L]]
	)
)

>> Multiset([1.0 1.0 1.0 2.0 3.0 3.0], =)
>> .storeString
Multiset(
	Dictionary(
		[1.0 -> 3L, 2.0 -> 1L, 3.0 -> 2L]
	)
)
```

Convert the list _x_ to a `Multiset`.
At a `List` of integers:

```
>>> Multiset([1 1 1 3 3 5], ==)
>>> .sortedElements
[1 -> 3, 3 -> 2, 5 -> 1]

>>> Multiset([1 1 1 3 3 5], ==)
>>> .sortedCounts
[3 -> 1, 2 -> 3, 1 -> 5]
```

Count occurrences of characters in a string:

```
>>> List'occurrences'
>>> .Multiset(==)
>>> .sortedCounts
[
	3 -> 'c',
	2 -> 'r', 2 -> 'e',
	1 -> 'o', 1 -> 'u', 1 -> 'n', 1 -> 's'
]
```

To convert a collection to a `Multiset` use `collectionToMultiset` (or `Multiset`),
to convert a `Multiset` to a `Set` use `multisetToSet` (or `Set`),
to convert a `Multiset` to a `List` use `multitsetToList` (or `List`).

Empty multi-sets can be constructed by `comparatorToMultiset`:

```
>>> ==.comparatorToMultiset
Multiset([], ==)
```

* * *

See also: Dictionary, Set, add, addWithOccurrences, isImmediate, remove, sortedCounts, sortedElements, valuesAndCounts

Guides: Set Functions

References:
_Mathematica_
[1](https://mathworld.wolfram.com/Multiset.html)
[2](https://reference.wolfram.com/language/ref/Tally.html),
_Smalltalk_
5.7.1.4
5.7.6,
_W_
[1](https://en.wikipedia.org/wiki/Multiset)

Categories: Collection, Type
