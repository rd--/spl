# resolvedPromise

- _resolvedPromise(x)_

Answers either a new `Promise` resolved with the object _x_,
or _x_ itself if it is a `Promise`.

```
>>> let p = 'x'.resolvedPromise;
>>> let q = p.resolvedPromise;
>>> (p.isPromise, q.isPromise, p == q)
(true, true, true)
```

_Note_:
This is the static method _Promise.resolve_ in Tc39.

* * *

See also: Promise, rejectedPromise

Guides: Asynchronous Functions

References:
_Tc39_
[1](https://tc39.es/ecma262/multipage/control-abstraction-objects.html#sec-promise.resolve)
