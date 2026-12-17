# harmoniousNumber

- _harmoniousNumber(n)_

Answer the _n_-th harmonius number,
the unique positive solution of _x^(n+1)=x+1_,
also called morphic numbers or generalized golden ratios.

_n=1_,
OEIS [A001622](https://oeis.org/A001622):

```
>>> 1.harmoniousNumber
1.0.goldenRatio

>>> let k = 1.harmoniousNumber;
>>> (k ^ 2.0) - k - 1.0
0.0
```

_n=2_,
the smallest Pisot-Vijayaraghavan number,
OEIS [A060006](https://oeis.org/A060006):

```
>>> 2.harmoniousNumber
1.0.plasticRatio

>>> let k = 2.harmoniousNumber;
>>> (k ^ 3.0) - k - 1.0
0
```

_n=3_,
OEIS [A060007](https://oeis.org/A060007):

```
>>> 3.harmoniousNumber
1.22074

>>> let k = 3.harmoniousNumber;
>>> (k ^ 4.0) - k - 1.0
0.0
```

_n=4_,
OEIS [A160155](https://oeis.org/A160155):

```
>>> 4.harmoniousNumber
1.16730

>>> let k = 4.harmoniousNumber;
>>> (k ^ 5.0) - k - 1.0
0.0
```

_n=5_,
OEIS [A230159](https://oeis.org/A230159):

```
>>> 5.harmoniousNumber
1.13472

>>> let k = 5.harmoniousNumber;
>>> (k ^ 6.0) - k - 1.0
0.0
```

_n=6_,
OEIS [A230160](https://oeis.org/A230160):

```
>>> 6.harmoniousNumber
1.11278

>>> let k = 6.harmoniousNumber;
>>> (k ^ 7.0) - k - 1.0
0
```

Harmonious numbers:

~~~spl svg=A
1:23.collect(harmoniousNumber/1)
.scatterPlot
~~~

![](Help/Image/harmoniousNumber-A.svg)

* * *

See also: goldenRatio, padovanSequence, plasticRatio

Guides: Mathematical Functions

References:
_OEIS_
[1](https://oeis.org/A001622)
[2](https://oeis.org/A060006)
[3](https://oeis.org/A060007)
[4](https://oeis.org/A160155)
[5](https://oeis.org/A230159)
[6](https://oeis.org/A230160)

Further Reading: van der Laan (1960, 1983), de Spinadel (2009)
