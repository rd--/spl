# typeDictionary

- _typeDictionary(system)_

A `Dictionary` at `system` to hold the set of `Type`s:

```
>>> system.typeDictionary
>>> .isDictionary
true

>>> system.typeDictionary
>>> .elementType
'Type'
```

`List` is a type:

```
>>> system.typeDictionary
>>> .includesKey('List')
true

>>> system.typeDictionary['List']
>>> .isType
true
```

`isList` is a method at type `List`:

```
>>> system
>>> .typeDictionary['List']
>>> .methodDictionary
>>> .includesKey('isList/1')
true
```

`square/1` is a method at type `Number`:

```
>>> system
>>> .traitDictionary['@Number']
>>> .methodDictionary
>>> .includesKey('square/1')
true
```

Find the types that have a slot named _cache_:

```
>>> system.typeDictionary.select { :x |
>>> 	x.slotNameList.includes('cache')
>>> }.keys
[
	'BezierCurve'
	'Markdown'
	'HelpFile'
	'RatioTuning'
]
```

* * *

See also: System, Type, methodDictionary, packageDictionary, traitDictionary

Guides: Reflection Functions
