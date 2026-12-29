# Nil

`Nil` is the `Type` of the value `nil`.

```
>>> nil.typeName
'Nil'
```

There are `ifNil` and `ifNotNil` control structures:

```
>>> nil.respondsTo(ifNil/2)
true
```

There are two and three argument forms:

```
>>> let t = system.typeDictionary['Nil'];
>>> let m = t.methodDictionary;
>>> m.keys.includes('ifNil/3')
true
```

* * *

See also: Void, ?, ??, ~?, ifNil, ifNotNil, nil

Guides: Nil Functions

References:
_Mathematica_
[1](https://reference.wolfram.com/language/ref/Null.html)
[2](https://reference.wolfram.com/language/ref/None.html)
[3](https://reference.wolfram.com/language/ref/Nothing.html),
_Python_
[1](https://docs.python.org/3/library/types.html#types.NoneType),
_Smalltalk_
5.3.2

Categories: Object, Nil, Type
