# nextRandomFloat

- _nextRandomFloat(r, min=0.0, max=1.0)_

Answer the next random number at the random number generator _r_.
The answer will be between _min_ (inclusive) and _max_ (exclusive).

```
>>> Sfc32(54321)
>>> .nextRandomFloat(0.0, 1.0)
0.02639
```

If these are omitted the answer is between `zero` and `one`.

```
>>> Sfc32(54321)
>>> .nextRandomFloat
0.02639
```

Equivalent scaling using `*` and `+`:

```
>>> Sfc32(12345)
>>> .nextRandomFloat(3.0, 9.0)
7.80664

>>> Sfc32(12345)
>>> .nextRandomFloat * 6.0 + 3.0
7.80664
```

Answer the next thirteen random numbers scaled to lie between one and nine as integers:

```
>>> let r = Sfc32(29315);
>>> {
>>> 	(r.nextRandomFloat * 8.0 + 1.0)
>>> } ! 13L
[
	5.29117 2.59013 3.72817 7.02526 3.27978
	8.24660 6.09699 2.21650 6.64631 5.84116
	3.24931 1.55591 2.80762
]
```

Plot uniform distribution:

~~~spl svg=A
let rng = Sfc32(698412);
(
	{
		rng.nextRandomFloat(-1.0, 1.0)
	} ! 99L
).linePlot
~~~

![](Help/Image/nextRandomFloat-A.svg)

* * *

See also: RandomNumberGenerator, nextRandomSmallInteger, randomReal

Guides: Random Number Generators

Categories: Random
