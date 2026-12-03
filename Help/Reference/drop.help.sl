# drop

- _drop([x₁ x₂ …], n=1)_

Answer a copy of the sequence _x_ without the first _n_ places.

At `List`:

```
>>> [5 4 3 2 1].drop
[4 3 2 1]

>>> [5 4 3 2 1].drop(3)
[2 1]

>>> [1 .. 6].drop(2)
[3 .. 6]
```

Dropping zero items is the `identity`:

```
>>> [1 2].drop(0)
[1 2]
```

At `Range`:

```
>>> 1:5.drop(3)
4:5

>>> 1:5.drop(0)
1:5

>>> 1:5.drop(5)
1:0
```

At `String`:

```
>>> '>>> x'.drop(4)
'x'
```

If _n_ is negative,
answer a copy of _x_ without the last _n_ places:

```
>>> [1 2].drop(-1)
[1]

>>> 'short text'.drop(-5)
'short'
```

Equivalent to `dropLast` with positive _n_:

```
>>> [5 4 3 2 1].drop(-3)
[5 4]

>>> [5 4 3 2 1].dropLast(3)
[5 4]
```

Removing more elements than the length of the sequence gives an empty result:

```
>>> [5 4 3 2 1].drop(-8)
[]

>>> [1 2].drop(3)
[]

>>> [].drop(3)
[]
```

* * *

See also: allButFirst, dropFirst, dropLast, dropWhile, take

Guides: List Functions

References:
_Apl_
[1](http://aplwiki.com/wiki/Drop),
_Haskell_
[1](https://hackage.haskell.org/package/base/docs/Prelude.html#v:drop),
_J_
[1](https://code.jsoftware.com/wiki/Vocabulary/curlyrtco)
[2](https://www.jsoftware.com/help/dictionary/d531.htm),
_Mathematica_
[1](https://reference.wolfram.com/language/ref/Drop.html),
_Swift_
[1](https://developer.apple.com/documentation/swift/array/dropfirst(_:))
