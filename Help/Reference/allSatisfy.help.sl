# allSatisfy

- _allSatisfy(c, f/1)_

Evaluate the function _f_ with the elements of the collection _c_.
If _f_ answers `false` for any element,
answers `false`,
otherwise answers `true`.
Only tests elements until one answers `false`.

```
>>> [1 3 5 7 9].allSatisfy(isOdd/1)
true

>>> 1:5.allSatisfy(isOdd/1)
false

>>> 1:5.allSatisfy { :each | each > 3 }
false
```

The empty list always answers `true`:

```
>>> [].allSatisfy(isOdd/1)
true
```

Does not traverse tree structures, see `deepAllSatisfy`:

```
>>> let m = [3 3].iota;
>>> (
>>> 	m.allSatisfy(isList/1),
>>> 	m.deepAllSatisfy(isIntegerValuedNumber/1)
>>> )
(true, true)
```

Does not mutate receiver:

```
>>> let a = [1 3 5 7 9];
>>> let b = a.allSatisfy(isOdd/1);
>>> (a, b)
([1 3 5 7 9], true)
```

* * *

See also: allTrue, anySatisfy, deepAllSatisfy, noneSatisfy

Guides: Boolean Functions, Predicate Functions

References:
_Haskell_
[1](https://hackage.haskell.org/package/base/docs/Prelude.html#v:all),
_Mathematica_
[1](https://reference.wolfram.com/language/ref/And.html)
[2](https://reference.wolfram.com/language/ref/AllTrue.html)
[3](https://reference.wolfram.com/language/ref/ArrayQ.html),
_Smalltalk_
5.7.1.1,
_Swift_
[1](https://developer.apple.com/documentation/swift/array/allsatisfy(_:))

Categories: Testing
