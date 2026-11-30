# negabinaryExpansion

- _negabinaryExpansion(n)_

Answer the base negative two representation of _n_.

Base negative two representation of _n_,
OEIS [A039724](https://oeis.org/A039724):

```
>>> 0L:20L.negabinaryExpansion
>>> .collect { :n |
>>> 	n.fromDigits
>>> }
[
	    0
	    1
	  110
	  111
	  100
	  101
	11010
	11011
	11000
	11001
	11110
	11111
	11100
	11101
	10010
	10011
	10000
	10001
	10110
	10111
	10100
]
```

The numbers having the same representation in binary and negabinary,
the Moser–de Bruijn sequence,
OEIS [A000695](https://oeis.org/A000695):

```
>>> 0L:1200L.select { :n |
>>> 	let a = n.negabinaryExpansion;
>>> 	let b = n.binaryExpansion;
>>> 	a = b
>>> }
48L.moserDeBruijnSequence
```

Number of ones when _n_ is written in base negative two,
OEIS [A027615](https://oeis.org/A027615):

```
>>> 0L:21L.collect { :n |
>>> 	n.negabinaryExpansion
>>> 	.occurrencesOf(1L)
>>> }
[0 1 2 3 1 2 3 4 2 3 4 5 3 4 2 3 1 2 3 4 2 3]
```

Base negative two is supported by `integerDigits` and therefore `digitCount`:

```
>>> 19L.integerDigits(-2L)
[1 0 1 1 1]

>>> 0L:21L.collect { :n |
>>> 	n.digitCount(-2L, 1L)
>>> }
[0 1 2 3 1 2 3 4 2 3 4 5 3 4 2 3 1 2 3 4 2 3]
```

Regarded as base two and then evaluated,
OEIS [A005351](https://oeis.org/A005351):

```
>>> 0L:20L.negabinaryExpansion
>>> .collect { :n |
>>> 	n.fromDigits(2L)
>>> }
[
	 0  1  6  7  4  5 26 27 24 25
	30 31 28 29 18 19 16 17 22 23
	20
]
```

Regarded as base two and then evaluated,
OEIS [A005351](https://oeis.org/A005351):

~~~spl svg=A oeis=A005351
0L:341L.negabinaryExpansion
.collect { :n |
	n.fromDigits(2)
}.stepPlot
~~~

![](Help/Image/negabinaryExpansion-A.svg)

Alternating sum of reverse of negabinary expansion of _n_,
OEIS [A065360](https://oeis.org/A065360):

~~~spl svg=B oeis=A065360
0:99.collect { :n |
	n.negabinaryExpansion
	.reverse
	.alternatingSum
}.discretePlot
~~~

![](Help/Image/negabinaryExpansion-B.svg)

Number of ones when _n_ is written in base negative two,
OEIS [A027615](https://oeis.org/A027615):

~~~spl svg=C oeis=A027615
0:85.collect { :n |
	n.negabinaryExpansion
	.occurrencesOf(1)
}.discretePlot
~~~

![](Help/Image/negabinaryExpansion-C.svg)

* * *

See also: binaryExpansion, digitCount, integerDigits

Guides: Integer Functions

References:
_Mathematica_
[1](https://mathworld.wolfram.com/Negabinary.html),
_W_
[1](https://en.wikipedia.org/wiki/Negative_base)
