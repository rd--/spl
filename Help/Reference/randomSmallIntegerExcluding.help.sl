# randomSmallIntegerExcluding

- _randomSmallIntegerExcluding(r, [min max], f/1, shape)_

Answer an array of the indicated _shape_ containing random integer between _min_ and _max_,
that do not match the predicate function _f_.

Random odd integers:

```
>>> let r = Sfc32(37194);
>>> r.randomSmallIntegerExcluding(
>>> 	[1.0 23.0], isEven/1, [5L 5L]
>>> )
[
	15.0  7.0  1.0 17.0  1.0;
	17.0  5.0 15.0 17.0 13.0;
	 5.0 11.0 19.0  7.0  1.0;
	 3.0  1.0 15.0 23.0 15.0;
	21.0 11.0 23.0 17.0 23.0
]
```

Random non-zero integers:

```
>>> let r = Sfc32(37194);
>>> r.randomSmallIntegerExcluding(
>>> 	[-23 23], isZero/1, [5 5]
>>> )
[
	  6.0  20.0 -11.0 -22.0   9.0;
	-22.0  10.0  -4.0   8.0 -14.0;
	 -7.0  -1.0 -12.0   6.0 -16.0;
	 10.0 -16.0   2.0 -14.0  -2.0;
	 21.0  14.0  -9.0 -12.0 -23.0
]
```

* * *

See also: randomInteger, randomReal, randomSmallInteger

Guides: Random Number Functions
