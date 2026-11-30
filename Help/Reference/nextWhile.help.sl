# nextWhile

- _nextWhile(s, f/1)_

Answer a `List` of the next items in the stream _s_ for as long as the function _f_,
applied to each item,
answers `true`.

```
>>> (1 .. Infinity)
>>> .Stream
>>> .reject(isEven/1)
>>> .nextWhile { :x |
>>> 	x < 11
>>> }
[1 3 5 7 9 11]
```

* * *

See also: Stream, next, nextUntil, takeWhile

Guides: Stream Functions

Categories: Accessing, Stream
