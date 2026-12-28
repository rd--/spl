# Dictionary

- _Dictionary([k₁ v₁; k₂ v₂; …])_
- _Dictionary([k₁ -> v₁, k₂ -> v₂, …])_

`Dictionary` is a collection trait holding behaviours common to collections of associations,
and also a type representing a dictionary where keys are compared according to `=`,
the equality operator.

At `List`,
a two column matrix:

```
>>> let d = Dictionary[
>>> 	'x' 1; 'y' 2; 'z' 3
>>> ];
>>> (d.size, d.keys, d.values)
(3, ['x' 'y' 'z'], [1 2 3])
```

At `List`,
of `Association` values:

```
>>> let d = Dictionary[
>>> 	1 -> -1, 2 -> -2, 3 -> -3
>>> ];
>>> (d.size, d.keys, d.values)
(3, [1 2 3], [-1 -2 -3])
```

It is an error if there are duplicate keys:

```
>>> {
>>> 	Dictionary['x' -> 1, 'x' -> 2]
>>> }.hasError
true
```

Heterogenous keys and values:

```
>>> Dictionary['x' 1; 2 'y']
>>> .keys
['x' 2]

>>> Dictionary['x' -> 1, 2 -> 'y']
>>> .values
[1 'y']
```

`Dictionary` is a `Type`:

```
>>> system
>>> .typeDictionary['Dictionary']
>>> .isType
true
```

`Dictionary` is a `Trait`:

```
>>> system
>>> .traitDictionary['@Dictionary']
>>> .isTrait
true
```

Types implementing `Dictionary`:

```
>>> system
>>> .traitTypes('@Dictionary')
>>> .sort!
[
	'Dictionary'
	'IntegerMap'
	'Map'
	'Record'
	'Storage'
	'TypedDictionary'
]
```

The required methods are:

- `atIfAbsent`
- `keysAndValuesDo`
- `put!`
- `size`

Dictionaries are homogenous sets of key and value pairs,
called associations,
with the property that each key occurs at most once.

The uniqueness of keys is determined using a `comparator`,
for `Map` and `Record` it is `==`,
for `Dictionary` it is `=`.

Dictionaries are indexed using the unique `key` to obtain the corresponding `value`.

The required methods are:

- `atIfAbsent`
- `keysAndValuesDo`
- `put`
- `size`

The `Dictionary` type is less efficient than both `Map`,
the identity dictionary type,
and `Record`,
the string dictionary type.

A `Dictionary` with `String` keys:

```
>>> Dictionary(x: 1, y: 2, z: 3)
>>> .keysAndValues
['x' 1; 'y' 2; 'z' 3]
```

A `Dictionary` with `Float` keys:

```
>>> let d = Dictionary[
>>> 	1.0 -> 'x', 2.0 -> 'y', 3.0 -> 'z'
>>> ];
>>> (d.keys, d.values, d.associations)
(
	[1.0 2.0 3.0],
	['x' 'y' 'z'],
	[1.0 -> 'x', 2.0 -> 'y', 3.0 -> 'z']
)
```

A `Dictionary` specified as a two column matrix:

```
>>> let d = Dictionary[1 'x'; 2 'y'];
>>> (d.keys, d.values)
([1 2], ['x' 'y'])
```

The empty `Dictionary`:

```
>>> let d = Dictionary();
>>> (d.size, d.isEmpty, d.comparator)
(0, true, =)
```

A `Dictionary` with lists for keys:

```
>>> let d = Dictionary[
>>> 	[1 2] -> 3,
>>> 	[4 5] -> 6
>>> ];
>>> (
>>> 	d.keys,
>>> 	d.keys.collect { :each | d[each] },
>>> 	d.values
>>> )
([1 2; 4 5], [3 6], [3 6])
```

Construct a dictionary with a specified comparator:

```
>>> let d = Dictionary();
>>> d.comparator := ~;
>>> d[0] := 1;
>>> d[1E-9] := 2;
>>> d[-1E-9] := 3;
>>> (d.size, d.associations)
(1, [0 -> 3])
```

Methods for accessing:

- `associationAtIfAbsent`
- `associationAt`
- `atIfAbsent`
- `at`
- `keyAtValueIfAbsent`
- `keyAtValue`
- `keys`
- `values`

Methods for testing:

- `includesKey`
- `includes`

Methods for enumerating:

- `associationsDo`
- `do`
- `keysAndValuesDo`
- `keysDo`
- `valuesDo`

Empty dictionaries can be constructed by `comparatorToDictionary`:

```
>>> ==.comparatorToDictionary
Map()

>>> Map().size
0L

>>> =.comparatorToDictionary
Dictionary()

>>> Dictionary().size
0L
```

* * *

See also: Association, List, Map, Record

Guides: Dictionary Functions, Dictionary Syntax

References:
_Mathematica_
[1](https://reference.wolfram.com/language/ref/Association.html),
_Python_
[1](https://docs.python.org/3/builtins/stdtypes.html#dict),
_W_
[1](https://en.wikipedia.org/wiki/Associative_array)

Categories: Collection, Trait
