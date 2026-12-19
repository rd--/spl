# fareySequence

- _fareySequence(n)_

Answer the Farey sequence of order _n_.

The Farey sequence of order _n_ is the sorted sequence of reduced fractions between 0 and 1 with denominators not exceeding _n_.

The first four Farey sequences:

```
>>> 1:4.collect(fareySequence/1)
[
	0/1 1/1;
	0/1 1/2 1/1;
	0/1 1/3 1/2 2/3 1/1;
	0/1 1/4 1/3 1/2 2/3 3/4 1/1
]

>>> 1:4.collect { :n |
>>> 	n.totientSummatoryFunction + 1
>>> }
[2 3 5 7]
```

The Farey sequence of order five:

```
>>> 5.fareySequence
[
	0/1 1/5 1/4 1/3 2/5
	1/2 3/5 2/3 3/4 4/5
	1/1
]

>>> 5.totientSummatoryFunction + 1
11
```

The Farey sequence of order six:

```
>>> 6.fareySequence
[
	0/1 1/6 1/5 1/4 1/3
	2/5 1/2 3/5 2/3 3/4
	4/5 5/6 1/1
]

>>> 6.totientSummatoryFunction + 1
13
```

Find the 17th element of the Farey sequence of order 24,
and the 500th of order 50:

```
>>> 24.fareySequence[17]
2/21

>>> 24.totientSummatoryFunction + 1
181

>>> 50.fareySequence[500]
29/45

>>> 50.totientSummatoryFunction + 1
775
```

Denominators of Farey sequence of order twelve,
a subsequence of OEIS [A006843](https://oeis.org/A006843):

```
>>> 12.fareySequence
>>> .collect(denominator/1)
[
	 1 12 11 10  9  8  7  6 11  5
	 9  4 11  7 10  3 11  8  5 12
	 7  9 11 2  11  9  7 12  5  8
	11  3 10  7 11  4  9  5 11  6
	 7  8  9 10 11 12  1
]

>>> 12.totientSummatoryFunction + 1
47
```

The length of a Farey sequence for a few small orders,
OEIS [A005728](https://oeis.org/A005728):

```
>>> 1:12.collect(fareySequence/1)
>>> .collect(size/1)
[2 3 5 7 11 13 19 23 29 33 43 47]
```

Compare with a closed-form formula in terms of Euler’s totient function `eulerPhi`,
OEIS [A005728](https://oeis.org/A005728):

```
>>> 1:12.collect { :n |
>>> 	1 + 1:n.eulerPhi.sum
>>> }
[2 3 5 7 11 13 19 23 29 33 43 47]
```

The product of all nonzero elements of the Farey sequence for a few small orders:

```
>>> 2:11.collect { :n |
>>> 	n.fareySequence
>>> 	.allButFirst
>>> 	.product
>>> }
[
	1/2 1/9 1/48 1/1250
	1/9000 2/2941225 3/172103680
	1/13610558304 1/720135360000
	1/5147281912068450
]
```

Lengths of longer Farey sequences, _50_ and _99_,
then _200,300,400,500_:

```
>>> 50.fareySequence.size
775

>>> 50.totientSummatoryFunction + 1
775

>>> 99.fareySequence.size
3005

>>> 99.totientSummatoryFunction + 1
3005

>>> (2:5 * 100).collect { :n |
>>> 	n.fareySequence.size
>>> }
[12233 27399 48679 76117]
```

The number of Farey fractions of order _n_ that are _<=1/2_,
OEIS [A049806](https://oeis.org/A049806):

```
>>> 1:23.collect { :n |
>>> 	n.fareySequence.count { :x |
>>> 		x <= 1/2
>>> 	}
>>> }
[
	 1  2  3  4  6  7 10 12 15 17
	22 24 30 33 37 41 49 52 61 65
	71 76 87
]
```

Terms of Farey sequence:

~~~spl svg=A
23.fareySequence
.linePlot
~~~

![](Help/Image/fareySequence-A.svg)

Numerators of Farey sequence of order twenty-three:

~~~spl svg=B
23.fareySequence.numerator
.scatterPlot
~~~

![](Help/Image/fareySequence-B.svg)

Denominators of Farey sequence of order twenty-three:

~~~spl svg=C
23.fareySequence
.denominator
.scatterPlot
~~~

![](Help/Image/fareySequence-C.svg)

Diferrences between adjacent mediants:

~~~spl svg=D
let f = 20.fareySequence;
(2 .. f.size - 1).collect { :i |
	let p = f[i - 1].mediant(f[i]);
	let q = f[i].mediant(f[i + 1]);
	q - p
}.discretePlot
~~~

![](Help/Image/fareySequence-D.svg)

Draw the Farey sunburst:

~~~spl svg=E
let a = 9.fareySequence;
let b = a.collect(components/1);
let c = b.collect(reverse/1);
[1 1; 1 -1; -1 1; -1 -1].collect { :m |
	[
		([m] * b).Line,
		([m] * c).Line
	]
}
~~~

![](Help/Image/fareySequence-E.svg)

The first twelve sequences,
the _y_ coordinate is given by the order:

~~~spl svg=F
1:12.collect { :y |
	y.fareySequence.collect { :x |
		[x y]
	}
}.scatterPlot
~~~

![](Help/Image/fareySequence-F.svg)

A metric by Neville where _u/v=2/7_:

~~~spl svg=G
let [u, v] = [2, 7];
27.fareySequence.collect { :n |
	let [x, y] = n.numeratorDenominator;
	((v * x) - (u * y)).abs
}.scatterPlot
~~~

![](Help/Image/fareySequence-G.svg)

Plot the difference between the mean and mediant of adjacent pairs of a Farey sequence:

~~~spl svg=H
26.fareySequence
.adjacentPairs
.collect { :each |
	each.mean - each.mediant
}.scatterPlot
~~~

![](Help/Image/fareySequence-H.svg)

Plot the relative term-wise difference between the mean and mediant of adjacent pairs of a Farey sequence:

~~~spl svg=I
27.fareySequence
.adjacentPairsCollect { :p :q |
	let a = [p q].mean;
	let b = [p q].mediant;
	(a - b) / (q - p)
}.scatterPlot
~~~

![](Help/Image/fareySequence-I.svg)

The numerators of the Farey sequences in turn,
OEIS [A006842](https://oeis.org/A006842):

~~~spl svg=J oeis=A006842
1:9.collect { :n |
	n.fareySequence.numerator
}.catenate.scatterPlot
~~~

![](Help/Image/fareySequence-J.svg)

The denominators of the Farey sequences in turn,
OEIS [A006843](https://oeis.org/A006843):

~~~spl svg=K oeis=A006843
1:9.collect { :n |
	n.fareySequence.denominator
}.catenate.scatterPlot
~~~

![](Help/Image/fareySequence-K.svg)

Number of fractions in Farey series of order _n_,
OEIS [A005728](https://oeis.org/A005728):

~~~spl svg=L oeis=A005728
1:65.collect { :n |
	n.fareySequence.size
}.discretePlot
~~~

![](Help/Image/fareySequence-L.svg)

Triangular array read by rows,
the number of Farey fractions of order _n_ that are _<=1/k_,
OEIS [A049805](https://oeis.org/A049805):

~~~spl svg=M oeis=A049805
1:11.triangularArray { :n :k |
	n.fareySequence.count { :x |
		x <= (1 / k)
	}
}.catenate.discretePlot
~~~

![](Help/Image/fareySequence-M.svg)

* * *

See also: Fraction, eulerPhi, gcd, isFareyPair, minkowskiQuestionMark, sternBrocotSequence, sternBrocotTree, subdivide, totientSummatoryFunction

Guides: Integer Functions, Integer Sequence Functions, Mathematical Sequences

References:
_Mathematica_
[1](https://mathworld.wolfram.com/FareySequence.html)
[2](https://reference.wolfram.com/language/ref/FareySequence.html),
_OEIS_
[1](https://oeis.org/A005728)
[2](https://oeis.org/A006842)
[3](https://oeis.org/A006843),
_W_
[1](https://en.wikipedia.org/wiki/Farey_sequence)

Further Reading: Farey 1816, Guthery 2011
