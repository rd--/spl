# mediant

- _mediant(a/c, b/d)_
- _mediant([n/d₁ n/d₂ …])_

For fractions _a/c_ and _b/d_ answer _(a+b)/(c+d)_.
The mediant lies strictly between the two fractions.

```
>>> 1/2.mediant(3/4)
2/3

>>> 3/2.mediant(3/1)
2/1
```

In the unary case answers the sum of the numerators divided by the sum of the denominators,
also called the generalised mediant,
or the weighted mediant with weight one:

```
>>> [1/2 3/4].mediant
2/3

>>> [
>>> 	3/2 5/4;
>>> 	3/2 4/3;
>>> 	5/4 6/5;
>>> 	9/8 10/9;
>>> 	9/8 19/17;
>>> 	19/17 10/9
>>> ].collect(mediant/1)
[4/3 7/5 11/9 19/17 28/25 29/26]
```

* * *

See also: fareySequence, sternBrocotTree, weightedMediant

Guides: Mathematical Functions

References:
_Mathematica_
[1](https://mathworld.wolfram.com/Mediant.html),
_Xenharmonic_
[1](https://en.xen.wiki/w/Mediant),
_W_
[1](https://en.wikipedia.org/wiki/Mediant_(mathematics))
