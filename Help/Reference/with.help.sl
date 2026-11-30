# with

- _with(x, f/1)_

Evaluate the unary function _f_ with the object _x_ as argument and answer the answer of _f_
This is `swap` of `unaryApply`.
`with` is an alias for `in`

```
>>> 9.with(sqrt/1)
3

>>> 3.with(square/1)
9

>>> (3 * 3 * 3).with(cubeRoot/1)
3
```

_Rationale:_
The _with_ methods in Smalltalk are all class methods and do not translate to Spl.

* * *

See also: also, in, unaryApply

Guides: Function Functions

References:
_Kotlin_
[1](https://kotlinlang.org/docs/scope-functions.html#with)
[2](https://kotlinlang.org/api/latest/jvm/stdlib/kotlin/with.html)

Categories: Behaviour
