# elementType

- _elementType(c, f/0)_

Answer the uniform `typeName` each element of the collection _c_,
else the answer of _f_, or `nil` in the unary case.

At `Range`:

```
>>> 1L:9L.elementType
'Integer'

>>> (1.0 .. 9.0).elementType
'Float'
```

At `List`:

```
>>> [
>>> 	1 2 3;
>>> 	4 5 6;
>>> 	7 8 9
>>> ].elementType
'List'
```

At `NumericArray`:

```
>>> [
>>> 	1 2 3;
>>> 	4 5 6;
>>> 	7 8 9
>>> ].NumericArray.elementType
'Float'
```

At a heterogeneous `List`:

```
>>> [1 2/3 4J5 '6' 7L].elementType
nil
```

At the empty `List`:

```
>>> [].elementType
nil
```

At `Record`:

```
>>> (x: 1.0, y: 2.0, z: 3.0)
>>> .elementType
'Float'
```

The binary case evaluates the function _f_ if there is no uniform type,
or if the collection is empty:

```
>>> [1 2/3 4J5 '6' 7L]
>>> .elementType { 'Any' }
'Any'
```

At empty list:

```
>>> [].elementType { 'Unknown' }
'Unknown'
```

At one element list:

```
>>> [23.0].elementType { 'Any' }
'Float'
```

At `List` of `String`:

```
>>> 'english'
>>> .namedAlphabet
>>> .elementType { 'Any' }
'String'
```

* * *

See also: elementTypeIfAbsent, elementTypes, keyType, typeName

Guides: Collection Functions, Reflection Functions
