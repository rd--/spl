# noneSatisfy

- _noneSatisfy(c, f/1)_

Evaluate the function _f_ with the elements of the collection _c_.
If _f_ answers `true` for any element answer `false`, otherwise answer `true`.

```
>>> [].noneSatisfy(isOdd/1)
true

>>> [1 3 5 7 9].noneSatisfy(isEven/1)
true

>>> [1 2 3 4 5].noneSatisfy(isOdd/1)
false
```

At empty list always answers `true`:

```
>>> [].noneSatisfy(isOdd/1)
true
```

At `Record`:

```
>>> (a: 2, b: 3, c: 6).noneSatisfy(isOdd/1)
false
```

* * *

See also: allFalse, allSatisfy, anySatisfy, noneTrue

Guides: Boolean Functions, Predicate Functions

References:
_Mathematica_
[1](https://reference.wolfram.com/language/ref/NoneTrue.html)
[2](https://reference.wolfram.com/language/ref/Nor.html)
