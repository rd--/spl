# bitOr

- _bitOr(i, j)_
- _bitOr([i j …])_

Answers the bitwise or of the integers _i_ and _j_.

```
>>> 61L.bitOr(15L)
63L

>>> 61.0.bitOr(15.0)
63.0

>>> 2b0011.bitOr(2b0101)
2b0111

>>> 16b5A463CA6.bitOr(16b67376856)
16b7F777CF6

>>> [61 15 63].integerDigits(2, 6)
[1 1 1 1 0 1; 0 0 1 1 1 1; 1 1 1 1 1 1]
```

At large `Integer`:

```
>>> (3L ^ 40L).bitOr(5L ^ 40L)
9094947020656640004005559649L
```

Use negative numbers:

```
>>> -2L.bitOr(-3L)
-1L

>>> -2.0.bitOr(-3.0)
-1.0
```

The unary form reduces over a collection:

```
>>> [3333 5555 7777 9999].bitOr
16383
```

Truth table for or:

```
>>> bitOr/2.outer([1 0], [1 0])
[1 1; 1 0]

>>> [0 1; 0 1].bitOr([0 0; 1 1])
[0 1; 1 1]
```

Bitwise or of _n_ and _n-1_,
OEIS [A086799](https://oeis.org/A086799):

~~~spl svg=A oeis=A086799
let n = 1:100;
n.bitOr(n - 1).linePlot
~~~

![](Help/Image/bitOr-A.svg)

Bitwise or of _n_ and _2n_,
OEIS [A163617](https://oeis.org/A163617):

~~~spl svg=B oeis=A163617
let n = 0:63;
n.bitOr(2 * n).discretePlot
~~~

![](Help/Image/bitOr-B.svg)

Bitwise or of _n_ and _2n_ and _3n_:

~~~spl svg=C
1:64.functionPlot { :i |
	[i, i * 2, i * 3].bitOr
}
~~~

![](Help/Image/bitOr-C.svg)

Matrix plot of the bitwise and of the first few integers:

~~~spl png=D
bitOr/2
.table(-31:31, -31:31)
.rescale
.Greymap
~~~

![](Help/Image/bitOr-D.png)

`bitAnd` and `bitOr` bitwise,
OEIS [A086099](https://oeis.org/A086099):

~~~spl svg=E oeis=A086099
0:63.collect { :n |
	0:n.collect { :k |
		k.bitAnd(n - k)
	}.bitOr
}.stepPlot
~~~

![](Help/Image/bitOr-E.svg)

Bitwise or table,
read by antidiagonals,
OEIS [A003986](https://oeis.org/A003986):

~~~spl svg=F oeis=A003986
0:21.triangularArray { :n :k |
	k.bitOr(n - k)
}.catenate.scatterPlot
~~~

![](Help/Image/bitOr-F.svg)

Nim-values from game of Kopper’s Nim,
OEIS [A053398](https://oeis.org/A053398):

~~~spl svg=G oeis=A053398
19.antidiagonalArray { :x :y |
	let z = (x - 1).bitOr(y - 1);
	(z + 1).integerExponent(2)
}.catenate.scatterPlot
~~~

![](Help/Image/bitOr-G.svg)

Bitwise logical or triangular array,
OEIS [A080098](https://oeis.org/A080098):

~~~spl svg=H oeis=A080098
0:19.triangularArray(bitOr/2)
.catenate.scatterPlot
~~~

![](Help/Image/bitOr-H.svg)

Bitwise logical implies triangular array,
OEIS [A265705](https://oeis.org/A265705):

~~~spl svg=I oeis=A265705
0:19.triangularArray { :n :k |
	(n = 0).if {
		0
	} {
		let m = (2 ^ n.bitLength) - 1 - k;
		m.bitOr(n)
	}
}.catenate.scatterPlot
~~~

![](Help/Image/bitOr-I.svg)

Bitwise or of adjacent terms of the Stern-Brocot sequence,
OEIS [A283986](https://oeis.org/A283986):

~~~spl svg=J oeis=A283986
let k = 200;
let a = k.sternBrocotSequence;
2:k.collect { :n |
	a[n - 1].bitOr(a[n])
}.scatterPlot
~~~

![](Help/Image/bitOr-J.svg)

* * *

See also: bitAnd, bitNot, bitXor, or

Guides: Bitwise Functions, Boolean Functions, Logical Operators

References:
_Mathematica_
[1](https://mathworld.wolfram.com/OR.html)
[2](https://reference.wolfram.com/language/ref/BitOr.html),
_Smalltalk_
5.6.5.7

Categories: Logic
