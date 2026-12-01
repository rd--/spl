# iota

- _iota(shape, start=1, step=1)_

Index generator.

In the scalar case answer a `List` of `Integer` indices:

```
>>> 5.iota
[1 2 3 4 5]

>>> 2L ^ 6.iota
[2 4 8 16 32 64]
```

In the vector case answer an array of indices with the indicated shape:

```
>>> [2 3].iota
[
	1 2 3;
	4 5 6
]

>>> 6.iota.reshape([2 3])
[
	1 2 3;
	4 5 6
]

>>> [3 2].iota
[
	1 2;
	3 4;
	5 6
]

>>> 6.iota.reshape([3 2])
[
	1 2;
	3 4;
	5 6
]
```

The ternary case specifies the _start_ and _step_ values,
which need not be integers:

```
>>> 5.iota(3.0, 4.0)
[3.0 7.0 11.0 15.0 19.0]

>>> [3.0, 7.0 .. 19.0]
[3 7 11 15 19]

>>> 5.iota(1/2, 7/2)
[1/2 4/1 15/2 11/1 29/2]

>>> [3 3].iota(3L, 4L)
[
	 3  7 11;
	15 19 23;
	27 31 35
]

>>> [2 3 4].iota(0L, 1L)
[
	 0  1  2  3;
	 4  5  6  7;
	 8  9 10 11
	:;
	12 13 14 15;
	16 17 18 19;
	20 21 22 23
]
```

Start counting again and again,
OEIS [A002260](https://oeis.org/A002260)
and [A004736](https://oeis.org/A004736):

```
>>> 1:7.collect(iota/1)
[
	1;
	1 2;
	1 2 3;
	1 2 3 4;
	1 2 3 4 5;
	1 2 3 4 5 6;
	1 2 3 4 5 6 7
]

>>> 1:7.collect { :i |
>>> 	i.iota(i, -1)
>>> }
[
	1;
	2 1;
	3 2 1;
	4 3 2 1;
	5 4 3 2 1;
	6 5 4 3 2 1;
	7 6 5 4 3 2 1
]
```

Start counting again and again,
OEIS [A002260](https://oeis.org/A002260):

~~~spl svg=A oeis=A002260
1:17.collect(iota/1).catenate.scatterPlot
~~~

![](Help/Image/iota-A.svg)

Start counting again and again,
backwards,
OEIS [A004736](https://oeis.org/A004736):

~~~spl svg=B oeis=A004736
1:17.collect { :i |
	i.iota(i, -1)
}.catenate.scatterPlot
~~~

![](Help/Image/iota-B.svg)

A banded matrix:

~~~spl svg=C
let a = [7 23].iota;
((a * 5.0).sin - (a * 13.0).cos)
.colourMatrixPlot
~~~

![](Help/Image/iota-C.svg)

Where supported `iota` is displayed as ⍳.

* * *

See also: rank, reshape, shape

Guides: Array Functions, List Functions, Matrix Functions

References:
_Apl_
[1](https://aplwiki.com/wiki/Index_Generator),
_J_
[1](https://code.jsoftware.com/wiki/Vocabulary/idot)
[2](https://www.jsoftware.com/help/dictionary/didot.htm),
_OEIS_
[1](https://oeis.org/A002260)
[2](https://oeis.org/A004736)

Unicode: U+2373 ⍳ APL Functional Symbol Iota
