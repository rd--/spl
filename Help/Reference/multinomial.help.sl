# multinomial

- _multinomial(c)_

Answer the multinomial coefficient of the collection _c_,
the number of distinct permutations in a multiset of cardinalty _|c|_ and multiplicities _c_.

```
>>> [1L 2L 1L].multinomial
12
```

With non-integer values:

```
>>> [2.0 0.2 5.0].multinomial
34.3178

>>> [3.0 7.0 5.0 6.0]./.multinomial
1.32595

>>> [3.0 11.0 5.0 6.0]./.multinomial
1.27878
````

Values of `multinomial` at fixed points:

```
>>> (1L .. 5L).collect { :n |
>>> 	[n 2L 3L].multinomial
>>> }
[60 210 560 1260 2520]
```

Values at zero:

```
>>> [0L 0L 1L].multinomial
1

>>> [0L 0L 0L].multinomial
1
```

The number of distinct permutations of _Mississippi_ is:

```
>>> 'Mississippi'.counts
['i' -> 4, 'M' -> 1, 'p' -> 2, 's' -> 4]

>>> [4L 1L 2L 4L].multinomial
34650
```

Sum of multinomial coefficients of integer partitions of _n_,
OEIS [A005651](https://oeis.org/A005651):

```
>>> 1L:12L.collect { :n |
>>> 	n.integerPartitions
>>> 	.sum(multinomial/1)
>>> }
[
	1 3 10 47 246 1602 11481 95503
	871030 8879558 98329551 1191578522
]
```

Plot over a subset of the reals:

~~~spl svg=A
(-2.0 -- 4.0).functionPlot { :x |
	[x 0.5 3.0].multinomial
}
~~~

![](Help/Image/multinomial-A.svg)

* * *

See also: binomial, factorial, multichoose

Guides: Combinatorial Functions, Set Functions

References:
_Mathematica_
[1](https://mathworld.wolfram.com/MultinomialCoefficient.html)
[2](https://reference.wolfram.com/language/ref/Multinomial.html),
_W_
[1](https://en.wikipedia.org/wiki/Multinomial_theorem)
