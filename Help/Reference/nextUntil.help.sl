# nextUntil

- _nextUntil(, f/1)_

Answer a `List` of the next items in the stream _s_ for as long as the function _f_,
applied to each item,
answers `false`.

```
>>> (1 .. Infinity)
>>> .Stream
>>> .reject(isEven/1)
>>> .nextUntil { :x |
>>> 	x > 9
>>> }
[1 3 5 7 9 11]
```

* * *

See also: Stream, next, nextWhile, takeWhile

Guides: Stream Functions

Categories: Accessing
