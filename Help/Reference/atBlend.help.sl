# atBlend

- _atBlend([x₁ x₂ …], n)_

Answer a linearly interpolated value between the two closest indices.

```
>>> [2 3 5 6].atBlend(3.2)
5.2

>>> [2 3 5 6].indexOfInBetween(5.2)
3.2
```

Out of range indices answer end points:

```
>>> [2 3 5 6].atBlend(-1)
2

>>> [2 3 5 6].atBlend(7)
6
```

At matrix:

```
>>> [
>>> 	0.0 0.0 0.0;
>>> 	0.0 0.5 1.5
>>> ].atBlend(1.75)
[0.0 0.375 1.125]
```

Resample sequence:

~~~spl svg=A
(1.0 -- 4.0).discretize(16)
.collect { :each |
	[1 2 4 7].atBlend(each)
}.discretePlot
~~~

![](Help/Image/atBlend-A.svg)

* * *

See also: at, atAllBlend, atFold, atPin, atWrap, blend, indexOfInBetween, linearInterpolation, listInterpolation, resample

Guides: Indexing Functions

References:
_SuperCollider_
[1](https://doc.sccode.org/Classes/SequenceableCollection.html#-atBlend)

Categories: Accessing
