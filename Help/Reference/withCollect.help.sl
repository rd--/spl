# withCollect

- _withCollect(c₁, c₂, f/2)_

Collect and answer the result of evaluating the binary function _f_,
with corresponding elements from each sequence _c_.
There are both copying and in-place forms.
The in-place form answers `nil`.

Copying form at `Range`:

```
>>> 9:1:-1.withCollect(1:9) { :p :q |
>>> 	p * 2 + q
>>> }
[19, 18 .. 11]

>>> 3L:9L.withCollect(2L:8L, /)
[3/2 4/3 5/4 6/5 7/6 8/7 9/8]
```

In-place form at `List`:

```
>>> let x = [9, 8 .. 1];
>>> let y = x.withCollect!(1:9) { :p :q |
>>> 	p * 2 + q
>>> };
>>> (x, y)
([19, 18 .. 11], nil)
```

Copying form at `List`:

```
>>> let x = [9, 8 .. 1];
>>> let y = x.withCollect(1:9) { :p :q |
>>> 	p * 2 + q
>>> };
>>> (x, y)
([9, 8 .. 1], [19, 18 .. 11])
```

There are variant forms with distinct rules for how to behave when the sequences are of different lengths.

`withCollect` is equal to `withCollectWrapping`, which indexes the shorter sequence using `atWrap`:

```
>>> [1 2 3 4].withCollect([5 6 7 8 9], *)
[5 12 21 32 9]
```

`withCollectFolding` indexes the shorter sequence using `atFold`:

```
>>> [1 2 3 4].withCollectFolding(
>>> 	[5 6 7 8 9],
>>> 	*
>>> )
[5 12 21 32 27]
```

`withCollectTruncating` stops at the end of the shorter sequence:

```
>>> [1 2 3].withCollectTruncating(
>>> 	[4 5 6 7],
>>> 	*
>>> )
[4 10 18]
```

`withCollectEqual` signals an `error` if the sequenes are not of equal size:

```
>>> {
>>> 	[1 2 3].withCollectEqual(
>>> 		[4 5 6 7],
>>> 		*
>>> 	)
>>> }.hasError
true
```

* * *

See also: adaptToCollectionAndApply, collect, map, table, withCollectEqual, withCollectFolding, withCollectTruncating, withCollectWrapping, withIndexCollect, withReplace, withWithCollect

Guides: Elementwise Functions, List Functions

References:
_Haskell_
[1](https://hackage.haskell.org/package/base/docs/Prelude.html#v:zipWith),
_Mathematica_
[1](https://reference.wolfram.com/language/ref/MapThread.html)

Categories: Enumerating
