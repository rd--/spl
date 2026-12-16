# name

- _name(x)_

Answer the name of the object _x_, if it has one.

At a named `Function`,
named methods are named functions:

```
>>> +.name
'plusSign/2'

>>> +.isFunction
true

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

A let bound function name is knowable:

```
>>> let f = { :x | x };
>>> f/1.name
'f/1'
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
