# name

- _name(x)_

Answer the name of the object _x_, if it has one.

At `Function`:

```
>>> +.name
'plusSign/2'

>>> sqrt/1.name
'sqrt/1'
```

Note that aliased blocks are not identical,
because they have different names:

```
>>> =.name
'equalsSign/2'

>>> isEqual/2.name
'isEqual/2'

>>> = == isEqual/2
false
```

The name of an anonymous function is the empty `String`:

```
>>> { }.name
''
```

At `Symbol`:

```
>>> `x`.name
'x'
```

At `Error`:

```
>>> Error('message text').name
'Error'
```

At `Type`:

```
>>> [].typeDefinition.name
'List'
```

* * *

See also: Error, description, error, messageText

Guides: Error Functions, Reflection Functions

References:
_Smalltalk_
5.5.1.5
