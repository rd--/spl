# swap

- _swap(f/2)_

Answer a function that applies the function _f_ with the arguments reversed.

As operator adverb:

```
>>> 3 - 1
2

>>> 1 -.swap 3
2
```

It is an error if _f_ is not binary:

```
>>> { {}.swap }.hasError
true

>>> { identity/1.swap }.hasError
true
```

* * *

See also: Function

Guides: Function Arity, Function Functions, Operator Adverbs

References:
_Apl_
[1](https://aplwiki.com/wiki/Commute),
_Haskell_
[1](https://hackage.haskell.org/package/base/docs/Prelude.html#v:flip)
