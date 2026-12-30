# cumulativeMax

- _cumulativeMax([x₁ x₂ …])_

Cumulative maxima, `scan` or `max`.

At `List`,
equal to `runningMax`:

```
>>> [2 -Infinity 5 -1 0].cumulativeMax
[2 2 5 5 5]

>>> let a = [9 10 2 10 7 1 3 6 10 10];
>>> let b = a.cumulativeMax;
>>> let c = a.runningMax;
>>> (b, b = c)
([9 10 10 10 10 10 10 10 10 10], true)
```

At a matrix answer cumulative column minima:

```
>>> [1 3; 0 5; 2 2].cumulativeMax
[1 3; 1 5; 2 5]

>>> [3 5 2; 1 6 3; 7 8 1]
>>> .cumulativeMax
[
	3   5   2;
	3   6   3;
	7   8   3
]
```

* * *

See also: accumulate, cumulativeMin, min, prefixSum, scan

Guides: List Functions, Matrix Functions

References:
_Mathworks_
[1](https://mathworks.com/help/matlab/ref/double.cummax.html)
