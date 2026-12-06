# floor

- _floor(x, ε=0)_

Answer the integer nearest _x_ toward -∞, negative infinity.

At `Integer`:

```
>>> 1L.floor
1L

>>> -2L.floor
-2L
```

At `Float`:

```
>>> 1.1.floor
1L

>>> -2.1.floor
-3L
```

At `Fraction`:

```
>>> 3/2.floor
1L

>>> -3/2.floor
-2L
```

At `Decimal`:

```
>>> 3.141D.floor
3L
```

Floor of division:

```
>>> (10 / 3).floor
3

>>> (7 / 2).floor
3

>>> (-10 / 3).floor
-4

>>> (7.3 / 5.5).floor
1
```

Threads over lists:

```
>>> [-2, -1.5 .. 2].floor
[-2 -2 -1 -1 0 0 1 1 2]
```

There is a variant form at `Float`,
`floorFloat`,
that answers a `Float` value:

```
>>> 1.618.floorFloat
1.0

>>> 1.618.floor.Float
1.0
```

In the binary case, take the `ceiling` instead if _x_ is within ε:

```
>>> let x = (7L ^ 1L:7L);
>>> let y = x.geometricMean;
>>> (y.floor, y.floor(1E-12))
(2400, 2401)
```

A Kutz sequence,
OEIS [A007891](https://oeis.org/A007891):

```
>>> 1:20.collect { :n |
>>> 	(n - (2 * (n / 3).floor)) ^ 2
>>> }
[
	 1  4  1  4  9  4  9 16  9 16
	25 16 25 36 25 36 49 36 49 64
]
```

The unary operator form is sometimes defined to be `<`:

```
>>> let < = { :x | x.floor };
>>> 3.141.<
3
```

Number of binary partitions,
OEIS [A000123](https://oeis.org/A000123):

```
>>> let a = Map { :n |
>>> 	(n = 0).if {
>>> 		1
>>> 	} {
>>> 		a[(n / 2).floor] + a[n - 1]
>>> 	}
>>> };
>>> a[0 .. 13]
[1 2 4 6 10 14 20 26 36 46 60 74 94 114]
```

_⌊(88/n)_,
OEIS [A033408](https://oeis.org/A033408):

```
>>> (88 / 1:17).floor
[88 44 29 22 17 14 12 11 9 8 8 7 6 6 5 5 5]
```

_⌊(89/n)_,
OEIS [A033409](https://oeis.org/A033409):

```
>>> (89 / 1:17).floor
[89 44 29 22 17 14 12 11 9 8 8 7 6 6 5 5 5]
```

Nonnegative integers repeated,
OEIS [A004526](https://oeis.org/A004526):

```
>>> (0:13 / 2).floor
[0 0 1 1 2 2 3 3 4 4 5 5 6 6]
```

Concentric hexagonal numbers,
OEIS [A032528](https://oeis.org/A032528):

```
>>> let n = 0:9;
>>> (3 * n.square / 2).floor
[0 1 6 13 24 37 54 73 96 121]
```

Stepped line:

~~~spl syn=A
let m = xLine(48, 57, 7);
sinOsc([m m.floor].midiCps, 0) * 0.1
~~~

Floor is a staircase function:

~~~spl svg=A
(0.0 -- 8.0).functionPlot(floor/1)
~~~

![](Help/Image/floor-A.svg)

The Gauss map over a subset of the reals:

~~~spl svg=B
(-2.0 -- 2.0).discretize(250) { :x |
	(1 / x) - (1 / x).floor
}.scatterPlot
~~~

![](Help/Image/floor-B.svg)

The Gauss map over a subset of the complexes:

~~~spl png=C
[-1J-1 1J1].complexPlot { :z |
	(z ~ 0J0).if {
		z
	} {
		(1.0 / z) - (1.0 / z).floor
	}
}
~~~

![](Help/Image/floor-C.png)

Renyi’s beta expansion of 1 in base 3/2,
OEIS [A058840](https://oeis.org/A058840):

~~~spl svg=D oeis=A058840
let r = 3/2;
let x = 1;
let y = 2:104.collect { :n |
	let rx = r * x;
	x := (rx > 1).if { rx - 1 } { rx };
	(r * x).floor
};
([1 1] ++ y).discretePlot
~~~

![](Help/Image/floor-D.svg)

_n_ repeating _1+⌊(n/2)_ times,
OEIS [A055086](https://oeis.org/A055086):

~~~spl svg=E oeis=A055086
0:20.collect { :n |
	let k = (n / 2).floor + 1;
	[n] # k
}.catenate.stepPlot
~~~

![](Help/Image/floor-E.svg)

Triangular array of floor of division,
OEIS [A010766](https://oeis.org/A010766):

~~~spl svg=F oeis=A010766
1:17.triangularArray { :n :k |
	(n / k).floor
}.catenate.scatterPlot
~~~

![](Help/Image/floor-F.svg)

Maximum wins for longest winning streak,
OEIS [A182210](https://oeis.org/A182210):

~~~spl svg=G oeis=A182210
1:17.triangularArray { :n :k |
	k * (n + 1) / (k + 1)
}.floor.catenate.scatterPlot
~~~

![](Help/Image/floor-G.svg)

Number of ones in twos complement representation of _-n_,
OEIS [A008687](https://oeis.org/A008687):

~~~spl svg=H oeis=A008687
let a = Map { :n |
	(n < 2).if {
		n
	} {
		let m = n % 2;
		m + a[m + (n / 2).floor]
	}
};
a[0 .. 115].scatterPlot
~~~

![](Help/Image/floor-H.svg)

_⌊(n/10)-(n%10)_,
OEIS [A008687](https://oeis.org/A008687):

~~~spl svg=I oeis=A008687
0:199.collect { :n |
	(n / 10).floor - (n % 10)
}.scatterPlot
~~~

![](Help/Image/floor-I.svg)

_n+⌊(n/4)(-1^(n%4))_,
OEIS [A265888](https://oeis.org/A265888):

~~~spl svg=J oeis=A265888
0:65.collect { :n |
	n + ((n / 4).floor * (-1 ^ (n % 4)))
}.discretePlot
~~~

![](Help/Image/floor-J.svg)

The amusical permutation,
OEIS [A006368](https://oeis.org/A006368):

~~~spl svg=K oeis=A006368 permutation
0:65.collect { :n |
	n.isEven.if {
		3 * n / 2
	} {
		((3 * n + 2) / 4).floor
	}
}.discretePlot
~~~

![](Help/Image/floor-K.svg)

Integer part of A440 equal tempered piano key frequencies,
A0 is the first key,
OEIS [A214832](https://oeis.org/A214832):

~~~spl svg=L oeis=A214832
let n = 1:88;
(2 ^ ((n - 49) / 12) * 440).floor
.stepPlot
~~~

![](Help/Image/floor-L.svg)

Alternating sum of _⌊(n/i)_,
this is a finite sum,
OEIS [A059851](https://oeis.org/A059851):

~~~spl svg=M oeis=A059851
0:65.collect { :n |
	1:n.sum { :k |
		(n / k).floor
		-
		(2 * (n / (2 * k)).floor)
	}
}.discretePlot
~~~

![](Help/Image/floor-M.svg)

Largest square less than or equal to _n_,
OEIS [A048760](https://oeis.org/A048760):

~~~spl svg=N oeis=A048760
0:80.sqrt.floor.square.discretePlot
~~~

![](Help/Image/floor-N.svg)

_-1^(⌊(3k/2))*C(⌊((n+k)/2),k)_,
OEIS [A187660](https://oeis.org/A187660):

~~~spl svg=O oeis=A187660
0:12.triangularArray { :n :k |
	(-1 ^ (3 * k / 2).floor)
	*
	binomial(((n + k) / 2).floor, k)
}.catenate.discretePlot
~~~

![](Help/Image/floor-O.svg)

_C(⌊((n+k)/2),k)_,
OEIS [A046854](https://oeis.org/A046854):

~~~spl svg=P oeis=A046854
0:12.triangularArray { :n :k |
	binomial(((n + k) / 2).floor, k)
}.catenate.discretePlot
~~~

![](Help/Image/floor-P.svg)

Where supported `floor` is displayed as ⌊.

* * *

See also: ceiling, max, min, round

Guides: Integer Functions, Mathematical Functions, Rounding Functions

References:
_Apl_
[1](https://aplwiki.com/wiki/Floor),
_J_
[1](https://code.jsoftware.com/wiki/Vocabulary/ltdot),
_Julia_
[1](https://docs.julialang.org/en/v1/base/math/#Base.floor)
[2](https://docs.julialang.org/en/v1/base/math/#Base.fld),
_Haskell_
[1](https://hackage.haskell.org/package/base/docs/Prelude.html#v:floor),
_Mathematica_
[1](https://mathworld.wolfram.com/FloorFunction.html)
[2](https://reference.wolfram.com/language/ref/Floor.html),
_Smalltalk_
5.6.2.19,
_W_
[1](https://en.wikipedia.org/wiki/Floor_function)

Unicode: U+0230a ⌊ Left Floor, U+230B ⌋ Right Floor
