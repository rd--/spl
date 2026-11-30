# detectIfNone

- _detectIfNone(c, f/1, g/0)_

Evaluate the unary function _f_ with each of the elements of the collection _c_ as the argument.
Answer the first element for which _f_ evaluates to `true`.
If there is no such element,
evaluate and answer the no-argument function _g_.

```
>>> [5 4 3 2 1].detectIfNone { :each |
>>> 	each % 7 = 0
>>> } {
>>> 	nil
>>> }
nil

>>> 1:9.detectIfNone { :x | x > 9 } { nil }
nil
```

* * *

See also: detect, detectIfFoundIfNone, findFirst, reject, select

Guides: List Functions

References:
_Smalltalk_
5.7.1.12

Categories: Enumerating
