# argumentCount

- _argumentCount(f/n)_

Answer _n_,
the number of arguments that must be used to evaluate the _n_-ary function _f_.

```
>>> { }.argumentCount
0L

>>> { :x | x }.argumentCount
1L

>>> collect/2.argumentCount
2L
```

`arity` is an alias for `argumentCount`:

```
>>> { }.arity
0L
```

`argumentCount` is used to implement `cull`:

```
>>> { :x | x + 1 }.cull(3, 7)
4
```

* * *

See also: apply, argumentCount, parameterNames, cull

Guides: Function Functions, Function Semantics, Reflection Functions

References:
_Smalltalk_
5.4.1.1

Categories: Accessing
