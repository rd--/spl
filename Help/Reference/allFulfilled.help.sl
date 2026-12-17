# allFulfilled

- _allFulfilled([p₁ p₂ …])_

Answers a `Promise` which is fulfilled with a list of fulfillment values for the promises in the collection _p_,
or rejects with the reason of the first promise that rejects.
It resolves all elements of _p_ to promises as it runs this algorithm.

_Note_:
This is the static method _Promise.all_ in Tc39.

* * *

See also: Promise, anyFulfilled

Guides: Asynchronous Functions

References:
_Tc39_
[1](https://tc39.es/ecma262/multipage/control-abstraction-objects.html#sec-promise.all)
