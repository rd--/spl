# extendWrap

- extendWrap([x₁ x₂ …], n)_

Extend the list _x_ to have _n_ places by recycling.

```
>>> [1 2 3].extendWrap(11)
[1 2 3 1 2 3 1 2 3 1 2]
```

C.f. `extendPin` and `extendFold`:

```
>>> [1 2 3].extendPin(11)
[1 2 3 3 3 3 3 3 3 3 3]

>>> [1 2 3].extendFold(11)
[1 2 3 2 1 2 3 2 1 2 3]
```

C.f. `reshape`:

```
>>> [1 2 3].reshape([11])
[1 2 3 1 2 3 1 2 3 1 2]
```

* * *

See also: atWrap, extend!, extendFold, extendPin, reshape

Guides: List Functions

References:
_SuperCollider_
[1](https://doc.sccode.org/Classes/Array.html#-wrapExtend)
