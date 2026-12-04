# adaptToCollectionAndApply

- _adaptToCollectionAndApply(x, c, f/2)_

Request that the object _x_ adapt itself to operating with the collection _c_ elementwise,
and then apply the function _f_ with itself as the second parameter.

At `Float`, adapting to `List`:

```
>>> 4.0.adaptToCollectionAndApply(
>>> 	[1.0 2.0 3.0],
>>> 	-
>>> )
[-3.0 -2.0 -1.0]

>>> [1.0 2.0 3.0] - 4.0
[-3.0 -2.0 -1.0]
```

At `List`, adapting to `Range`:

```
>>> [4].adaptToCollectionAndApply(
>>> 	1:3,
>>> 	-
>>> )
[-3 -2 -1]

>>> 1:3 - [4]
[-3 -2 -1]
```

At `Range`, adapting to `List`:

```
>>> 4:4.adaptToCollectionAndApply(
>>> 	[1 2 3],
>>> 	-
>>> )
[-3 -2 -1]

>>> [1 2 3] - 4:4
[-3 -2 -1]
```

In the sequence case the adaptation is courtesy `map`:

```
>>> -.map([1 2 3], 4:4)
[-3 -2 -1]

>>> -.map(1:3, [4])
[-3 -2 -1]
```

* * *

See also: adaptToNumberAndApply, map, withCollect

Guides: Adapt To Protocol, Elementwise Functions

Categories: Converting
