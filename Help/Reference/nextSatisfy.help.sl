# nextSatisfy

- _nextSatisfy(s, f/1)_

Answer the next element of the stream _s_ that satisfies the predicate function _f_.

Read stream until element satisfies predicate:

```
>>> let s = Iterator[1 3 5 7 9];
>>> let e = s.nextSatisfy { :each |
>>> 	each >= 5
>>> };
>>> (e, s.position)
(5, 3)
```

* * *

See also: Iterator, Stream, next

Guides: Stream Functions
