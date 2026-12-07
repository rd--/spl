# isBinary

- _isBinary(x)_

At `Tree`,
answers if the tree is a binary tree:

```
>>> { :x | [x x] }
>>> .iterate(nil, 4)
>>> .expressionTree(nil)
>>> .isBinary
true
```

At `Scale`,
answers `true` if the scale has two step sizes:

```
>>> let a = 'Major'.namedScale;
>>> (a.isBinary, a.intervals, a.stepArity)
(true, [2 2 1 2 2 2 1], 2)
```

* * *

See also: Tree

Guides: Tree Functions
