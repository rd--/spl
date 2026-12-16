# randomSmallInteger

- _randomSmallInteger(r, [min max], shape)_

Answer an array of the indicated _shape_ containing random small integers between _min_ and _max_.
A `SmallInteger` is an integer valued `Float`.

Generate a random small integer between one and nine, inclusive:

```
>>> Sfc32(79143)
>>> .randomSmallInteger([1.0 9.0], [])
5.0
```

Generate a random small integer between 3 and 11, inclusive:

```
>>> Sfc32(79143)
>>> .randomSmallInteger([3.0 11.0], [])
7.0
```

Generate a `List` of thirteen random small integers:

```
>>> Sfc32(76941)
>>> .randomSmallInteger([1.0 9.0], [13L])
[
	4.0 1.0 3.0 5.0 4.0 2.0 6.0 4.0 9.0 1.0
	3.0 8.0 4.0
]
```

A 3×4 matrix of random small integers:

```
>>> Sfc32(49825)
>>> .randomSmallInteger([1.0 9.0], [3L 4L])
[
	5.0 8.0 5.0 7.0;
	8.0 3.0 7.0 4.0;
	2.0 6.0 8.0 1.0
]
```

A 2×2×2 array of random small integers:

```
>>> let r = Sfc32(12345);
>>> r.randomSmallInteger([1.0 9.0], [2 2 2])
[
	8.0 5.0;
	9.0 9.0
	:;
	4.0 7.0;
	5.0 8.0
]
```

Constrained random points on a circle:

~~~spl svg=A
Sfc32(79143)
.randomSmallInteger([-15.0 15.0], [100L 2L])
.select { :p |
	let h = p.square.sum.sqrt;
	h >= 10.0 & { h <= 15.0 }
}.PointCloud
~~~

![](Help/Image/randomSmallInteger-A.svg)

* * *

See also: RandomNumberGenerator, randomByteArray, randomElement, randomInteger, randomReal, randomSample

Guides: Random Number Functions

References:
_Mathematica_
[1](https://reference.wolfram.com/language/ref/RandomInteger.html)

Categories: Random
