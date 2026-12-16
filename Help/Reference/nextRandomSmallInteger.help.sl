# nextRandomSmallInteger

- _nextRandomSmallInteger(r, min, max)_

Answer the next random integer at the random number generator _r_.
The answer will be between _min_ (inclusive) and _max_ (inclusive).

```
>>> Sfc32(54321)
>>> .nextRandomSmallInteger(1.0, 9.0)
1.0

>>> Sfc32(12345)
>>> .nextRandomSmallInteger(-9.0, 9.0)
6.0
```

Answer the next thirteen random small integers between one and nine:

```
>>> let r = Sfc32(29315);
>>> {
>>> 	r.nextRandomSmallInteger(1.0, 9.0)
>>> } ! 13L
[5.0 2.0 4.0 7.0 3.0 9.0 6.0 2.0 7.0 6.0 3.0 1.0 3.0]
```

Plot, uniform distribution:

~~~spl svg=A
let r = Sfc32(901813);
(
	{
		r.nextRandomSmallInteger(1.0, 99.0)
	} ! 99L
).linePlot
~~~

![](Help/Image/nextRandomSmallInteger-A.svg)

* * *

See also: RandomNumberGenerator, nextRandomFloat, randomSmallInteger

Guides: Random Number Generators

Categories: Random
