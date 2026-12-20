# sortCounterClockwise

- _sortCounterClockwise([x₁ y₁; x₁ y₂ …])_

Sort a list of two-dimenional Cartesian coordinates into counter-clockwise order.
Break ties by the squared distance from the centroid.

Sort lattice points:

```
>>> [0 0; 2 2; 2 0; 0 2]
>>> .sortCounterClockwise
[0 0; 2 0; 2 2; 0 2]

>>> [3 10; 6 3; 10 2; 2 8; 3 3]
>>> .sortCounterClockwise
[3 3; 6 3; 10 2; 3 10; 2 8]
```

* * *

See also: Point, atan2, sortOn

Guides: Geometry Functions
