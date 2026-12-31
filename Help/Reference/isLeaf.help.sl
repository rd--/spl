# isLeaf

- _isLeaf(t)_

A `Tree` _t_ is a _leaf_ if it’s `size` is `zero`,
or equally if the `subTrees` list is empty.

```
>>> Tree(1, []).isLeaf
true

>>> Tree(1, [Tree(2, [])]).isLeaf
false
```

* * *

See also: Tree, isEmpty, isTree, size, zero

Guides: Predicate Functions, Tree Functions

References:
_Mathematica_
[1](https://reference.wolfram.com/language/ref/TreeLeafQ.html)
