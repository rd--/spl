# extend!

- _extend!(c, n, z=nil)_

The in-place form ensures the collection _c_ has _n_ places,
adding entries of _z_ as required.
Answers _c_.

If _c_ already has _n_ or more places,
equal to `identity`:

```
>>> let a = [1 2 3];
>>> let b = a.extend!(3, nil);
>>> (b, a == b)
([1 2 3], true)
```

Any newly created places have nil as the element:

```
>>> let a = [1 2 3];
>>> let b = a.extend!(5, nil);
>>> (b, a == b)
([1 2 3 nil nil], true)
```

If the collection has as more places than requested, it is answered unchanged:

```
>>> let a = [1 2 3 4 5];
>>> let b = a.extend!(3, nil);
>>> (b, a == b)
([1 2 3 4 5], true)
```

Sets cannot be extended,
since they cannot have duplicate elements:

```
>>> {
>>> 	IdentitySet().extend!(3, nil)
>>> }.hasError
true
```

* * *

See also: add!, extendWrap, size

Guides: List Functions

References:
_SuperCollider_
[1](https://doc.sccode.org/Classes/ArrayedCollection.html#-extend)
