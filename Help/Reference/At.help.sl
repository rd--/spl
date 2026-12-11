# At

`At` is a collection trait.

The required methods are:

- `atIfAbsent`

The implemented methods include:

- `at`
- `atIfPresent`
- `atIfPresentIfAbsent`
- `atOrMissing`
- `atOrNil`
- `atPath`

`At Syntax` is implemented in terms of `At` methods.

Note, however, that `atAll` is not implemented at `At`.
Instead is is implemented at `Sequence` since it requires `species` to decide the answer type.

`At` is a `Trait`:

```
>>> system
>>> .traitDictionary['@At']
>>> .isTrait
true
```

Types implementing `At`:

```
>>> system
>>> .traitTypes('@At')
>>> .sort!
[
	'AsciiString'
	'ByteArray'
	'CartesianCoordinates'
	'Dictionary'
	'DirectedEdge'
	'Float32Array'
	'Float64Array'
	'Heap'
	'IntegerMap'
	'LinkedList'
	'List'
	'ListView'
	'Map'
	'NumericArray'
	'PlanarCoordinates'
	'Range'
	'Record'
	'RunArray'
	'SortedList'
	'SparseArray'
	'String'
	'TimeSeries'
	'Tree'
	'TypedDictionary'
	'UndirectedEdge'
	'WeakMap'
]
```

* * *

See also: Collection, Indices, Put, at, includesIndex, indices, indicesDo, put, size, withIndexDo

Guides: Dictionary Functions, Indexing Functions, List Functions

Categories: Trait
