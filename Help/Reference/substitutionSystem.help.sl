# substitutionSystem

- _substitutionSystem(r, i, n)_

Answer a `List` representing the evolution of the substitution system with the rule _r_,
specified either as a `Map` or an association list,
from initial condition _i_ for _n_ steps.

Five steps of a `String` substitution system:

```
>>> Map['A' -> 'AB', 'B' -> 'A']
>>> .substitutionSystem('A', 5)
[
	'A'
	'AB'
	'ABA'
	'ABAAB'
	'ABAABABA'
	'ABAABABAABAAB'
]
```

Five steps of a substitution system that generates the infinite Fibonacci word,
OEIS [A003849](https://oeis.org/A003849):

```
>>> IntegerMap[0 -> [0 1], 1 -> 0]
>>> .substitutionSystem([0], 5)
[
	0;
	0 1;
	0 1 0;
	0 1 0 0 1;
	0 1 0 0 1 0 1 0;
	0 1 0 0 1 0 1 0 0 1 0 0 1
]
```

C.f. `fibonacciWord`:

```
>>> 1:13.fibonacciWord
[0 1 0 0 1 0 1 0 0 1 0 0 1]
```

A Fibonacci morphism,
OEIS [A106750](https://oeis.org/A106750),
converges to the Fibonacci word:

```
>>> IntegerMap[1 -> [1 2], 2 -> 1]
>>> .substitutionSystem([2], 6)
[
	2;
	1;
	1 2;
	1 2 1;
	1 2 1 1 2;
	1 2 1 1 2 1 2 1;
	1 2 1 1 2 1 2 1 1 2 1 1 2
]
```

Generate five steps in a Thue–Morse substitution system,
OEIS [A010060](https://oeis.org/A010060):

```
>>> IntegerMap[0 -> [0 1], 1 -> [1 0]]
>>> .substitutionSystem([0], 5)
[
	0;
	0 1;
	0 1 1 0;
	0 1 1 0 1 0 0 1;
	0 1 1 0 1 0 0 1 1 0 0 1 0 1 1 0;
	0 1 1 0 1 0 0 1 1 0 0 1 0 1 1 0
	1 0 0 1 0 1 1 0 0 1 1 0 1 0 0 1
]
```

C.f. `thueMorse`:

```
>>> [0 .. 2 ^ 5 - 1].thueMorse
[
	0 1 1 0 1 0 0 1 1 0 0 1 0 1 1 0
	1 0 0 1 0 1 1 0 0 1 1 0 1 0 0 1
]
```

The initial condition can be of any length:

```
>>> IntegerMap[0 -> [0 1], 1 -> [1 0]]
>>> .substitutionSystem([0 1 0], 3)
[
	0 1 0;
	0 1 1 0 0 1;
	0 1 1 0 1 0 0 1 0 1 1 0;
	0 1 1 0 1 0 0 1 1 0 0 1
	0 1 1 0 0 1 1 0 1 0 0 1
]
```

Rule with three tokens:

```
>>> [0 -> [1 2], 1 -> [1 2], 2 -> [0 1]]
>>> .substitutionSystem([0], 3)
[
	0;
	1 2;
	1 2 0 1;
	1 2 0 1 1 2 1 2
]
```

Derived rule:

```
>>> 1:3.collect { :n |
>>> 	n -> [1 .. n]
>>> }.substitutionSystem([3], 3)
[
	3;
	1 2 3;
	1 1 2 1 2 3;
	1 1 1 2 1 1 2 1 2 3
]
```

The regular paper folding sequence,
OEIS [A014577](https://oeis.org/A014577):

```
>>> [
>>> 	'a' -> 'ab',
>>> 	'b' -> 'cb',
>>> 	'c' -> 'ad',
>>> 	'd' -> 'cd'
>>> ].substitutionSystem('a', 5)
>>> .last.characters.collect { :c |
>>> 	['a' 'b'].includes(c).boole
>>> }
[
	1 1 0 1 1 0 0 1 1 1
	0 0 1 0 0 1 1 1 0 1
	1 0 0 0 1 1 0 0 1 0
	0 1
]
```

The Rudin-Shapiro sequence,
OEIS [A020985](https://oeis.org/A020985):

```
>>> [
>>> 	'a' -> 'ab',
>>> 	'b' -> 'ac',
>>> 	'c' -> 'db',
>>> 	'd' -> 'dc'
>>> ].substitutionSystem('a', 5)
>>> .last.characters.collect { :c |
>>> 	['a' 'b'].includes(c).if { 1 } { -1 }
>>> }
[
	 1  1  1 -1  1  1 -1  1  1  1
	 1 -1 -1 -1  1 -1  1  1  1 -1
	 1  1 -1  1 -1 -1 -1  1  1  1
	-1  1
]
```

The period-doubling sequence,
OEIS [A096268](https://oeis.org/A096268):

```
>>> [0 -> [0 1], 1 -> [0 0]]
>>> .substitutionSystem([0], 5)
>>> .last
[
	0 1 0 0 0 1 0 1 0 1
	0 0 0 1 0 0 0 1 0 0
	0 1 0 1 0 1 0 0 0 1
	0 1
]
```

The rule for the _Symmetry_ movement from T. Johnson’s _Automatic Music_:

```
>>> [1 -> [1 2 1], 2 -> [2 2]]
>>> .substitutionSystem([1], 3)
[
	1;
	1 2 1;
	1 2 1 2 2 1 2 1;
	1 2 1 2 2 1 2 1 2 2 2 2 1 2 1 2 2 1 2 1
]
```

The rule for the _Canon_ movement from T. Johnson’s _Automatic Music_:

```
>>> [1 -> [1 1 2], 2 -> [3 2], 3 -> [3 3]]
>>> .substitutionSystem([1], 4)
[
	1;
	1 1 2;
	1 1 2 1 1 2 3 2;
	1 1 2 1 1 2 3 2 1 1 2 1 1 2 3 2 3 3 3 2;
	1 1 2 1 1 2 3 2 1 1 2 1 1 2 3 2 3 3 3 2
	1 1 2 1 1 2 3 2 1 1 2 1 1 2 3 2 3 3 3 2
	3 3 3 3 3 3 3 2
]
```

The rule for the _One-Line_ movement from T. Johnson’s _Automatic Music_:

```
>>> [1 -> [2], 2 -> [3 1], 3 -> [1]]
>>> .substitutionSystem([2 3 1], 6)
[
	2 3 1;
	3 1 1 2;
	1 2 2 3 1;
	2 3 1 3 1 1 2;
	3 1 1 2 1 2 2 3 1;
	1 2 2 3 1 2 3 1 3 1 1 2;
	2 3 1 3 1 1 2 3 1 1 2 1 2 2 3 1
]
```

The rule for the _Hocket_ movement from T. Johnson’s _Automatic Music_:

```
>>> [[1 3] -> [1 3 3 2], [3 2] -> [3 2 1 3]]
>>> .substitutionSystem([1 3], 4)
[
	1 3;
	1 3 3 2;
	1 3 3 2 3 2 1 3;
	1 3 3 2 3 2 1 3 3 2 1 3 1 3 3 2;
	1 3 3 2 3 2 1 3 3 2 1 3 1 3 3 2
	3 2 1 3 1 3 3 2 1 3 3 2 3 2 1 3
]
```

The rule for the _Loops_ movement from T. Johnson’s _Automatic Music_:

```
>>> [[1 2] -> [], 1 -> 2, 2 -> [3 2 1], 3 -> 1]
>>> .substitutionSystem([2], 9)
[
	2;
	3 2 1;
	1 3 2 1 2;
	2 1 3 2 1;
	3 2 1 2 1 3 2 1 2;
	1 3 2 1 2 1 3 2 1;
	2 1 3 2 1 2 1 3 2 1 2;
	3 2 1 2 1 3 2 1 2 1 3 2 1;
	1 3 2 1 2 1 3 2 1 2 1 3 2 1 2;
	2 1 3 2 1 2 1 3 2 1 2 1 3 2 1
]

>>> [[1 2] -> [], 1 -> 2, 2 -> [3 2 1], 3 -> 1]
>>> .substitutionSystem([2], 27).last
[
	2 1 3 2 1
	2 1 3 2 1
	2 1 3 2 1
	2 1 3 2 1
	2 1 3 2 1
	2 1 3 2 1
	2 1 3 2 1
	2 1 3 2 1
	2 1 3 2 1
]
```

The rule for the first movement of T. Johnson’s _Formulas for String Quartet_:

```
>>> ['+' -> '+-+', '-' -> '--+']
>>> .substitutionSystem('+', 3)
[
	'+'
	'+-+'
	'+-+--++-+'
	'+-+--++-+--+--++-++-+--++-+'
]
```

Steps in constructing a Cantor set:

```
>>> [1 -> [1 0 1], 0 -> [0 0 0]]
>>> .substitutionSystem([1], 3)
[
	1;
	1 0 1;
	1 0 1 0 0 0 1 0 1;
	1 0 1 0 0 0 1 0 1
	0 0 0 0 0 0 0 0 0
	1 0 1 0 0 0 1 0 1
]
```

A ternary tribonacci triangle,
initial term may vary,
OEIS [A059832](https://oeis.org/A059832) _i=1_,
OEIS [A305390](https://oeis.org/A305390) _i=2_,
OEIS [A305391](https://oeis.org/A305391) _i=3_:

```
>>> [1 -> [2], 2 -> [3], 3 -> [1 2 3]]
>>> .substitutionSystem([1], 6)
[
	1;
	2;
	3;
	1 2 3;
	2 3 1 2 3;
	3 1 2 3 2 3 1 2 3;
	1 2 3 2 3 1 2 3 3 1 2 3 2 3 1 2 3
]
```

Fixed point of the morphism _0→01, 1→011_,
another version of the Fibonacci word,
OEIS [A096270](https://oeis.org/A096270):

```
>>> [0 -> [0 1], 1 -> [0 1 1]]
>>> .substitutionSystem([0], 3)
[
	0;
	0 1;
	0 1 0 1 1;
	0 1 0 1 1 0 1 0 1 1 0 1 1
]
```

Fixed point of the morphism _0→10, 1→110_,
OEIS [A114986](https://oeis.org/A114986):

```
>>> [0 -> [1 0], 1 -> [1 1 0]]
>>> .substitutionSystem([1], 3)
[
	1;
	1 1 0;
	1 1 0 1 1 0 1 0;
	1 1 0 1 1 0 1 0 1 1 0 1 1 0 1 0 1 1 0 1 0
]
```

Create a two-dimensional nested object,
analogous to a Cantor set,
the Sierpiński carpet:

~~~spl png=A
[
	0 -> [0 0 0; 0 0 0; 0 0 0],
	1 -> [1 1 1; 1 0 1; 1 1 1]
]
.substitutionSystem([[1]], 4)
.last
.Bitmap
~~~

![](Help/Image/substitutionSystem-A.png)

Generate a "C curve" fractal:

~~~spl svg=B
[
	0 -> [0 0 1],
	1 -> [1]
]
.substitutionSystem([0], 10)
.last
.collect { :x |
	-1 ^ x * 1.pi / 2
}
.anglePath
.Line
~~~

![](Help/Image/substitutionSystem-B.svg)

Approximate a Cantor staircase function:

~~~spl svg=C
[1 -> [1 0 1], 0 -> [0 0 0]]
.substitutionSystem([1], 5)
.last
.accumulate
.linePlot
~~~

![](Help/Image/substitutionSystem-C.svg)

Draw the Cantor square fractal, the binary complement of Cantor dust:

~~~spl png=D
[
	0 -> [0 1 0; 1 1 1; 0 1 0],
	1 -> [1 1 1; 1 1 1; 1 1 1]
]
.substitutionSystem([[0]], 4)
.last
.Bitmap
~~~

![](Help/Image/substitutionSystem-D.png)

Draw the partial complement of the Haferman carpet:

~~~spl png=E
[
	0 -> [1 1 1; 1 1 1; 1 1 1],
	1 -> [0 1 0; 1 0 1; 0 1 0]
]
.substitutionSystem([[0]], 4)
.last
.Bitmap
~~~

![](Help/Image/substitutionSystem-E.png)

The trajectory of 1 under the morphism _0→11,1→10_,
OEIS [A035263](https://oeis.org/A035263):

~~~spl svg=F oeis=A035263
[
	0 -> [1 1],
	1 -> [1 0]
].substitutionSystem([1], 6)
.last
.discretePlot
~~~

![](Help/Image/substitutionSystem-F.svg)

Fixed point of morphism _0→0,1→110_,
OEIS [A079559](https://oeis.org/A079559):

~~~spl svg=G oeis=A079559
[
	0 -> [0],
	1 -> [1 1 0]
].substitutionSystem([1], 5)
.last
.discretePlot
~~~

![](Help/Image/substitutionSystem-G.svg)

A block-fractal and reverse block-fractal sequence,
OEIS [A001468](https://oeis.org/A001468):

~~~spl svg=H oeis=A001468
[
	1 -> [1 2],
	2 -> [1 2 2]
].substitutionSystem([1], 4)
.last
.stepPlot
~~~

![](Help/Image/substitutionSystem-H.svg)

A ternary tribonacci triangle,
OEIS [A059832](https://oeis.org/A059832):

~~~spl svg=I oeis=A059832
[1 -> [2], 2 -> [3], 3 -> [1 2 3]]
.substitutionSystem([1], 7)
.catenate.discretePlot
~~~

![](Help/Image/substitutionSystem-I.svg)

Fixed point of the mapping _00→0010 01→010 10→000_ starting with _00_,
OEIS [A289016](https://oeis.org/A289016):

~~~spl svg=J oeis=A289016
[
	[0 0] -> [0 0 1 0],
	[0 1] -> [0 1 0],
	[1 0] -> [0 0 0]
].substitutionSystem([0 0], 8)
.last.discretePlot
~~~

![](Help/Image/substitutionSystem-J.svg)

Tribonacci word,
OEIS [A080843](https://oeis.org/A080843):

~~~spl svg=K oeis=A080843
Map[
	0 -> [0 1],
	1 -> [0 2],
	2 -> [0]
].substitutionSystem([0], 7)
.last.stepPlot
~~~

![](Help/Image/substitutionSystem-K.svg)

The right half of a bi-infinite word invariant under a balanced morphism,
OEIS [A307672](https://oeis.org/A307672):

~~~spl svg=L oeis=A307672
let r = [
	0 -> [5 0 1],
	1 -> [2 1 0],
	2 -> [1 2 3],
	3 -> [4 3 2],
	4 -> [3 4 5],
	5 -> [0 5 4]
];
let s = r.substitutionSystem([0], 5).last;
let k = (s.size / 2).ceiling;
s.last(k).discretePlot
~~~

![](Help/Image/substitutionSystem-L.svg)

Fixed point of morphism _0→0,1;1→0,1,0_,
a Sturmian word,
OEIS [A159684](https://oeis.org/A159684):

~~~spl svg=M oeis=A159684
[0 -> [0 1], 1 -> [0 1 0]]
.substitutionSystem([1], 6)
.last
.discretePlot
~~~

![](Help/Image/substitutionSystem-M.svg)

Binary expansion of the Thue or Roth constant,
OEIS [A014578](https://oeis.org/A014578):

~~~spl svg=N oeis=A014578
[0 -> [1 1 1], 1 -> [1 1 0]]
.substitutionSystem([1], 4)
.last
.discretePlot
~~~

![](Help/Image/substitutionSystem-N.svg)

* * *

See also: Association, Map, fibonacciWord, locallyCatenativeSequence, rudinShapiro, simpleLindenmayerSystem, thueMorse

Guides: Integer Sequence Functions

References:
_Mathematica_
[1](https://reference.wolfram.com/language/ref/SubstitutionSystem.html),
_OEIS_
[1](https://oeis.org/A003849)
[2](https://oeis.org/A010060)
[3](https://oeis.org/A014577)
[4](https://oeis.org/A020985)
[5](https://oeis.org/A096268)
