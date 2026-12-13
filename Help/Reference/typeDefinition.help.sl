# typeDefinition

- _typeDefinition(x)_

Answer the `Type` of the object _x_.

At `List`:

```
>>> [1 2 3].typeDefinition.name
'List'

>>> [1 2 3].typeName
'List'

>>> [1 2 3].typeDefinition.typeName
'Type'
```

At `Fraction`:

```
>>> 2/3.typeDefinition.name
'Fraction'
```

This is not called `type` since that is a very commonly used word and might ordinarily be used to name a slot of a type,
as it is for `BinaryLargeObject`.
The reflective method to answer the `Type` of a value is used only infrequently.

* * *

See also: Type, typeLookup, typeName

Guides: Reflection Functions
