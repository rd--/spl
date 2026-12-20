# sternBrocotTree

- _sternBrocotTree(n)_

Answer the Stern-Brocot `Tree` of depth _n_.

The terms of the tree to depth five in level order:

```
>>> 4.sternBrocotTree
>>> .levelOrderValues
[
	1/1
	1/2 2/1
	1/3 2/3 3/2 3/1
	1/4 2/5 3/5 3/4 4/3 5/3 5/2 4/1
]
```

The first four levels of the tree as an irregular table:

```
>>> 4.sternBrocotTree
>>> .levelOrderTable
[
	1/1;
	1/2 2/1;
	1/3 2/3 3/2 3/1;
	1/4 2/5 3/5 3/4 4/3 5/3 5/2 4/1
]
```

Numerators of Stern-Brocot (and also Farey) tree fractions,
OEIS [A007305](https://oeis.org/A007305),
omitting first two terms:

```
>>> 5.sternBrocotTree
>>> .levelOrderValues
>>> .numerator
[
	1
	1 2
	1 2 3 3
	1 2 3 3 4 5 5 4
	1 2 3 3 4 5 5 4 5 7 8 7 7 8 7 5
]
```

Denominators of Stern-Brocot tree fractions,
OEIS [A047679](https://oeis.org/A047679):

```
>>> 5.sternBrocotTree
>>> .levelOrderValues
>>> .denominator
[
	1
	2 1
	3 3 2 1
	4 5 5 4 3 3 2 1
	5 7 8 7 7 8 7 5 4 5 5 4 3 3 2 1
]
```

Product of numerator and denominator in Stern-Brocot tree,
OEIS [A119272](https://oeis.org/A119272):

```
>>> 5.sternBrocotTree
>>> .levelOrderValues
>>> .collect { :x |
>>> 	x.numerator * x.denominator
>>> }
[
	 1  2  2  3  6  6  3  4 10 15
	12 12 15 10  4  5 14 24 21 28
	40 35 20 20 35 40 28 21 24 14
	 5
]
```

The sorted values of the tree for depths one through four:

```
>>> 1:4.collect { :n |
>>> 	n.sternBrocotTree.values.sort!
>>> }
[
	1/1
	;
	1/2 1/1
	2/1
	;
	1/3 1/2 2/3 1/1
	3/2 2/1
	3/1
	;
	1/4 1/3 2/5 1/2 3/5 2/3 3/4 1/1
	4/3 3/2 5/3 2/1
	5/2 3/1
	4/1
]
```

The numerators of this tree are the terms of the Stern-Brocot sequence:

```
>>> 4.sternBrocotTree
>>> .items
>>> .collect(value/1)
>>> .sort!
>>> .collect(numerator/1)
[1 1 2 1 3 2 3 1 4 3 5 2 5 3 4]

>>> 16.sternBrocotSequence
[0 1 1 2 1 3 2 3 1 4 3 5 2 5 3 4]
```

The Stern-Brocot tree is a binary tree:

```
>>> 4.sternBrocotTree
>>> .isBinaryTree
true
```

Numerators of Stern-Brocot (and also Farey) tree fractions,
OEIS [A007305](https://oeis.org/A007305):

~~~spl svg=A oeis=A007305
8.sternBrocotTree
.levelOrderValues
.numerator
.scatterPlot
~~~

![](Help/Image/sternBrocotTree-A.svg)

Denominators of Stern-Brocot tree fractions,
OEIS [A047679](https://oeis.org/A047679):

~~~spl svg=B oeis=A047679
8.sternBrocotTree
.levelOrderValues
.denominator
.scatterPlot
~~~

![](Help/Image/sternBrocotTree-B.svg)

Replace each fraction _p/q_ in the Farey tree with _2p+q_,
OEIS [A049465](https://oeis.org/A049465):

~~~spl svg=C oeis=A049465
9.sternBrocotTree
.levelOrderValues
.select { :x |
	x <= 1
}.collect { :x |
	(2 * x.numerator) + x.denominator
}.scatterPlot
~~~

![](Help/Image/sternBrocotTree-C.svg)

Sum of numerator and denominator of fractions in the Farey tree,
OEIS [A049448](https://oeis.org/A049448):

~~~spl svg=D oeis=A049448
9.sternBrocotTree
.levelOrderValues
.select { :x |
	x <= 1
}.collect { :x |
	x.numerator + x.denominator
}.scatterPlot
~~~

![](Help/Image/sternBrocotTree-D.svg)

The _n=5_ Stern-Brocot tree:

~~~spl svg=E
5.sternBrocotTree
.treePlot
~~~

![](Help/Image/sternBrocotTree-E.svg)

* * *

See also: calkinWilfTree, mediant, sternBrocotNumber, sternBrocotSequence

Guides: Mathematical Sequences

References:
_Mathematica_
[1](https://mathworld.wolfram.com/Stern-BrocotTree.html),
_W_
[1](https://en.wikipedia.org/wiki/Stern%E2%80%93Brocot_tree)
[2](https://en.wikipedia.org/wiki/Farey_sequence)

Further Reading: Lehmer 1929, Stern 1858

Categories: Tree
