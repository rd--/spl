# contraharmonicMean

- _contraharmonicMean(c)_

The sum of the squares of the collection _c_ divided by the sum of _c_.

```
>>> [1 5 6].contraharmonicMean
31/6

>>> [2 4 7].contraharmonicMean
69/13
```

Symbolic evaluation:

```
>> [`x` `y`].contraharmonicMean
(/ (+ (* x x) (* y y)) (+ x y))
```

* * *

See also: arithmeticMean, harmonicMean, mean, median

Guides: Statistics Functions

References:
_Mathematica_
[1](https://reference.wolfram.com/language/ref/ContraharmonicMean.html),
_W_
[1](https://en.wikipedia.org/wiki/Contraharmonic_mean)
