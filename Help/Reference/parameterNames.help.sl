# parameterNames

- _parameterNames(f/n)_

Answer a `List` of `String` items giving the names of the parameters of the _n_-ary method _f_.

```
>>> size/1.parameterNames
['self']

>>> randomChoice/3.parameterNames
['self' 'r' 'shape']

>>> sinOsc/2.parameterNames
['freq' 'phase']

>>> arcTan/2.parameterNames
['self' 'operand']
```

At a `MethodInformation` value:

```
>>> let d = system.methodDictionary;
>>> d['collect'][2L]['List']
>>> .information
>>> .parameterNames
['self', 'aFunction/1']
```

Literal `Function` values do not store their parameter names,
and answer `nil`:

```
>>> { }.parameterNames
nil

>>> { :x | x }.parameterNames
nil

>>> { :x :y | x + y }.parameterNames
nil

>>> let f = { :x | x };
>>> f/1.parameterNames
nil
```

At the function implementing a method:

```
>>> system.methodLookupAtType(
>>> 	'collect',
>>> 	2L,
>>> 	'List'
>>> ).compiledFunction.parameterNames
nil
```

_Note:_
Not all methods with the same name and the same arity will use the same parameter names.
The parameter names reported can be for any one of the defined methods.

* * *

See also: Function, Method, argumentCount

Guides: Function Functions, Reflection Functions
