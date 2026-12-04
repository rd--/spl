# logSpace

- _logSpace(a, b, n)_

Answer an _n_ point logarithmically spaced list from _10^a_ to _10^b_.

At `Float`,
create a `List` of seven logarithmically spaced points in the interval _10^1 -- 10^5_:

```
>>> 1.0.logSpace(5.0, 7L)
[
	    10.00
	    46.42
	   215.44
	  1000.00
	  4641.60
	 21544.00
	100000.00
]
```

At `Complex`, create a `List` of eight evenly spaced points in the interval _10^1J2 -- 10^5J5_:

```
>>> 1J2.logSpace(5J5, 8L)
[
	-1.0701J-9.9426
	28.72J-23.76
	132.92J40.48
	147.3J496.6
	-1241.5J1478.6
	-7149.7J-822.3
	-12136J-23924
	49457J-86913
]
```

Variant to exclude end point:

```
>>> logSpace(2.0, 3.0, 4L)
[100.0 215.44 464.16 1000.0]

>>> logSpace(2.0, 3.0, 5L).allButLast
[100.0 177.83 316.23 562.34]
```

* * *

See also: discretize, linSpace, subdivide

Guides: Interpolation Functions

References:
_Mathworks_
[1](https://mathworks.com/help/matlab/ref/logspace.html),
_Python_
[1](https://numpy.org/doc/stable/reference/generated/numpy.logspace.html)
