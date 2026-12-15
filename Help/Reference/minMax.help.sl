# minMax

- _minMax(c)_

Scan the collection _c_ for minimum and maximum in one pass,
answering the results as a two-element `List`.
Alias for `minimumMaximum`.
Also called bounds.

Find the minimum and maximum of a `Range`:

```
>>> 1L:4L.minMax
[1 4]
```

Find the minimum and maximum of a `List`:

```
>>> [1.pi 1.3 1.e 10.sqrt].minMax
[1.3 10.sqrt]

>>> [3 1 2 5 4].minMax
[1 5]

>>> [3 3 3 3 3].minMax
[3 3]

>>> [2 4 -1 10 6 3 0 -16].minMax
[-16 10]
```

Minimum and maximum values of matrix columns and rows:

```
>>> let m = [
>>> 	16  2  3 13;
>>> 	5 11 10  8;
>>> 	9  7  6 12;
>>> 	4 14 15  1
>>> ];
>>> (m.minMax, m.transpose.minMax)
(
	[4 2 3 1; 16 14 15 13],
	[2 5 6 1; 16 11 12 15]
)
```

At `NaN`:

```
>>> [2.0 NaN 6.0 -5.0; 0.0 3.0 NaN 9.0]
>>> .minMax
>>> .deleteMissing(2)
[0 -5; 2 9]
```

At `Interval`:

```
>>> (1.0 -- 9.0).minMax
[1.0 9.0]

>>> (1L -- 9L).minMax
[1L 9L]
```

Relation to `quantile`:

```
>>> [3 1 2 5 4].minMax
[1 5]

>>> [3 1 2 5 4].quantile([0 1])
[1 5]
```

Relation to `coordinateBounds`:

```
>>> let c = [4 3].iota;
>>> (
>>> 	c.coordinateBounds,
>>> 	c.transpose.collect(minMax/1)
>>> )
(
	[1 10; 2 11; 3 12],
	[1 10; 2 11; 3 12]
)
```

* * *

See also: max, min

Guides: Statistics Functions

References:
_Mathematica_
[1](https://reference.wolfram.com/language/ref/MinMax.html),
_Mathworks_
[1](https://mathworks.com/help/matlab/ref/bounds.html),
_W_
[1](https://en.wikipedia.org/wiki/Maximum_and_minimum)
