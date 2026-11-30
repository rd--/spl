# primeBounds

- _primeBounds(n)_

Answer an `Interval` giving an upper and lower bound for the value of `prime` of _n_.

At `Integer`:

```
>>> 148933.primeBounds
(1919558.015 -- 2068491.015)

>>> 148933L.prime
1999993L

>>> let n = 148933L;
>>> n.primeBounds
>>> .includes(n.prime)
true
```

* * *

See also: prime, primePiBounds

Guides: Prime Number Functions

References:
_Mathematica_
[1](https://mathworld.wolfram.com/PrimeNumberTheorem.html),
_W_
[1](https://en.wikipedia.org/wiki/Prime_number_theorem)
