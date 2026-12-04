# isBinary

- _isBinary(x)_

Predicate to test if a value implements the `Binary` trait.

At `Float`:

```
>>> 23.0.isBinary
true

>>> 3.141.isBinary
false
```

At `Fraction`:

```
>>> 3/4.isBinary
false
```

At `Float` only 31-bit integer values answer `true`:

```
>>> 2.0 ^ 31.0 - 1.0
2_147_483_647.0

>>> (2.0 ^ 31.0 - 1.0).isBinary
true

>>> -2.0 ^ 31.0
-2_147_483_648.0

>>> (-2.0 ^ 31.0).isBinary
true
```

At `Integer`:

```
>>> 2_166_136_261.0.isBinary
false

>>> 2_166_136_261L.isBinary
true
```

At `Tree` answers if the tree is a binary tree:

```
>>> { :x | [x x] }
>>> .iterate(nil, 4)
>>> .expressionTree(nil)
>>> .isBinary
true
```

* * *

See also: Binary, Tree

Guides: Bitwise Functions, Tree Functions
