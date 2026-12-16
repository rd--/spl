# randomBit

- _randomBit(r, p, ⍴)_

Answer either `zero` or `one` at random,
with probablity _p_,
in array of shape ⍴,
utilising the random number generator _r_.

A random 3×9 matrix of bits, with equal probablity of being `zero` or `one`:

```
>>> let r = Sfc32(2166136261);
>>> r.randomBit(0.5, [3 9])
[
	1 1 0 0 0 0 0 1 1;
	0 0 1 0 0 0 0 0 1;
	0 0 0 1 0 0 1 0 1
]
```

The same array using `seedRandom` to set the system random number generator:

```
>>> 2166136261L.seedRandom;
>>> system.randomBit(0.5, [3 9])
[
	1 1 0 0 0 0 0 1 1;
	0 0 1 0 0 0 0 0 1;
	0 0 0 1 0 0 1 0 1
]
```

A `matrixPlot` of a 13×11 matrix where each cell has a 10% probablity of being `one`,
or equally a 90% chance of being `zero`:

~~~spl svg=A
Sfc32(67814)
.randomBit(0.1, [13 11])
.matrixPlot
~~~

![](Help/Image/randomBit-A.svg)

A `Bitmap` of a 50×90 matrix where each cell has a 33% probablity of being `one`,
or equally a 66% chance of being `zero`:

~~~spl png=B
Sfc32(701459)
.randomBit(0.33, [50 90])
.Bitmap
~~~

![](Help/Image/randomBit-B.png)

* * *

See also: randomBoolean, randomComplex, randomElement, randomInteger, randomReal, randomSmallInteger, seedRandom

Guides: Random Number Functions

Categories: Random
