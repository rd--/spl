# elementaryCellularAutomaton

- _elementaryCellularAutomaton(r, s, n)_

Implement the elementary cellular automaton given by rule _r_,
initial state _s_,
and step count _n_.

The cell configurations and their interpretation as binary integers:

```
>>> [
>>> 	1 1 1; 1 1 0; 1 0 1; 1 0 0;
>>> 	0 1 1; 0 1 0; 0 0 1; 0 0 0
>>> ].collect { :each |
>>> 	each.fromDigits(2)
>>> }
[7 6 5 4 3 2 1 0]
```

A rule number defines the result state for each possible cell configuration:

```
>>> 30.integerDigits(2, 8)
[0 0 0 1 1 1 1 0]

>>> 18.integerDigits(2, 8)
[0 0 0 1 0 0 1 0]
```

The first two steps of rule 30:

```
>>> 30.elementaryCellularAutomaton(
>>> 	[0 0 0 1 0 0 0],
>>> 	2
>>> )
[
	0 0 0 1 0 0 0;
	0 0 1 1 1 0 0;
	0 1 1 0 0 1 0
]
```

The first _n_ rows of the triangular array of rule 30,
OEIS [A070950](https://oeis.org/A070950):

```
>>> let n = 9;
>>> let m = n * 2 - 1;
>>> 30.elementaryCellularAutomaton(
>>> 	[1].centerArray([m], 0),
>>> 	n - 1
>>> ).withIndexCollect { :x :i |
>>> 	x.middle(i * 2 - 1)
>>> }
[
	1;
	1 1 1;
	1 1 0 0 1;
	1 1 0 1 1 1 1;
	1 1 0 0 1 0 0 0 1;
	1 1 0 1 1 1 1 0 1 1 1;
	1 1 0 0 1 0 0 0 0 1 0 0 1;
	1 1 0 1 1 1 1 0 0 1 1 1 1 1 1;
	1 1 0 0 1 0 0 0 1 1 1 0 0 0 0 0 1
]
```

Elementary cellular automaton rule 18:

~~~spl png=A
18.elementaryCellularAutomaton(
	[1].centerArray([101], 0),
	101
).Bitmap
~~~

![](Help/Image/elementaryCellularAutomaton-A.png)

Elementary cellular automaton rule 30:

~~~spl png=B
30.elementaryCellularAutomaton(
	[1].centerArray([101], 0),
	101
).Bitmap
~~~

![](Help/Image/elementaryCellularAutomaton-B.png)

Elementary cellular automaton rule 57:

~~~spl png=C
57.elementaryCellularAutomaton(
	[1].centerArray([101], 0),
	101
).Bitmap
~~~

![](Help/Image/elementaryCellularAutomaton-C.png)

Elementary cellular automaton rule 73:

~~~spl png=D
73.elementaryCellularAutomaton(
	[1].centerArray([101], 0),
	101
).Bitmap
~~~

![](Help/Image/elementaryCellularAutomaton-D.png)

Elementary cellular automaton rule 110:

~~~spl png=E
110.elementaryCellularAutomaton(
	[1].centerArray([101], 0),
	101
).Bitmap
~~~

![](Help/Image/elementaryCellularAutomaton-E.png)

Elementary cellular automaton rule 110, a finite spaceship pattern, moving right:

~~~spl png=F
110.elementaryCellularAutomaton(
	[
		0 0 0 1 0 0 1 1 0 1 1 1 1 1
		0 0 0 1 1 1 0 1 1 1
		0 0 0 1 0 0 1 1 0 1 1 1 1 1
	],
	100
).Bitmap
~~~

![](Help/Image/elementaryCellularAutomaton-F.png)

Elementary cellular automaton rule 110, a finite spaceship pattern, moving left:

~~~spl png=G
110.elementaryCellularAutomaton(
	[
		0 0 0 1 0 0 1 1 0 1 1 1 1 1
		1 0 0 1 1 1 1
		0 0 0 1 0 0 1 1 0 1 1 1 1 1
	],
	200
).Bitmap
~~~

![](Help/Image/elementaryCellularAutomaton-G.png)

Elementary cellular automaton rule 184 from a random initial state:

~~~spl png=H
let r = Sfc32(378452);
let s = r.randomInteger([0 1], [101]);
184.elementaryCellularAutomaton(
	s,
	101
).Bitmap
~~~

![](Help/Image/elementaryCellularAutomaton-H.png)

Ones in the _n_-th generation of elementary cellular automaton rule 30,
OEIS [A070952](https://oeis.org/A070952):

~~~spl svg=I oeis=A070952
let k = 100;
30.elementaryCellularAutomaton(
	[1].centerArray([k * 2], 0),
	k - 1
).collect(sum/1).stepPlot
~~~

![](Help/Image/elementaryCellularAutomaton-I.svg)

Number of zeroes in the _n_-th generation of elementary cellular automaton rule 30,
OEIS [A070951](https://oeis.org/A070951):

~~~spl svg=J oeis=A070951
let n = 115;
let m = n * 2 - 1;
30.elementaryCellularAutomaton(
	[1].centerArray([m], 0),
	n - 1
).withIndexCollect { :x :i |
	x.middle(i * 2 - 1)
	.occurrencesOf(0)
}.scatterPlot
~~~

![](Help/Image/elementaryCellularAutomaton-J.svg)

Elementary cellular automaton rule 109 from a random initial state,
note multiple independent local repeating patterns:

~~~spl png=K
109L.elementaryCellularAutomaton(
	Sfc32(385724)
	.randomInteger([0L 1L], [101L]),
	101
).Bitmap
~~~

![](Help/Image/elementaryCellularAutomaton-K.png)

Middle column of Rule-30 cellular automaton from a lone one cell,
OEIS [A051023](https://oeis.org/A051023):

~~~spl svg=L oeis=A051023
let n = 100;
30.elementaryCellularAutomaton(
	[1].centerArray([n], 0),
	n
).column(n // 2).discretePlot
~~~

![](Help/Image/elementaryCellularAutomaton-L.svg)

* * *

See also: arrayFilter, blockMap, centerArray, convolve, fromDigits, integerDigits, partition, substitutionSystem

References:
_Mathematica_
[1](https://mathworld.wolfram.com/ElementaryCellularAutomaton.html)
[2](https://reference.wolfram.com/language/ref/CellularAutomaton.html),
_OEIS_
[1](https://oeis.org/A070950),
_SEP_
[1](https://plato.stanford.edu/entries/cellular-automata/),
_W_
[1](https://en.wikipedia.org/wiki/Elementary_cellular_automaton)
[2](https://en.wikipedia.org/wiki/Rule_110)
