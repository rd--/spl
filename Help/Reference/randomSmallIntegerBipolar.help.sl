# randomSmallIntegerBipolar

- _randomSmallIntegerBipolar(n)_

Generate a random `Integer` between negative and positive _n_,
inclusive.

Draw enough random numbers to form complete set:

```
>>> let x = IdentitySet();
>>> 99.timesRepeat {
>>> 	x.include!(3.0.randomSmallIntegerBipolar)
>>> };
>>> x
(-3.0 .. 3.0).IdentitySet
```

* * *

See also: randomRealBipolar

Guides: Random Number Functions
