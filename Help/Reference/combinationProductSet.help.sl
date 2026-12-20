# combinationProductSet

- _combinationProductSet([x₁ x₂ …], n, o=2/1)_

Answer the combination product set of the numbers _x_ taken _n_ at a time,
reduced to octave _o_.

The _n=2_ combination product set of _1 1 3 5_:

```
>>> [1 1 3 5]
>>> .combinationProductSet(2)
[1/1 5/4 3/2 15/8]
```

The _n=2_ combination product set of _1 3 5 7_:

```
>>> [1 3 5 7]
>>> .combinationProductSet(2)
[1/1 7/6 5/4 35/24 5/3 7/4]
```

The _n=2_ combination product set of _1 3 5 9_,
combined with a transposition of itself:

```
>>> let a = [1 3 5 9];
>>> let b = a.combinationProductSet(2);
>>> let c = (b * 7/5).octaveReduce.sort!;
>>> (b, c, (b ++ c).sort!)
(
	[
		 1/1  9/8   5/4  3/2  5/3 15/8
	],
	[
		21/20 7/6  21/16 7/5 63/40 7/4
	],
	[
		 1/1 21/20  9/8  7/6  5/4 21/16
		 7/5  3/2  63/40 5/3  7/4 15/8
	]
)
```

The _n=2_ combination product set of
[1 5 7 11](https://en.xen.wiki/w/1-5-7-11_hexany):

```
>>> let a = [1 5 7 11];
>>> let b = a.combinationProductSet(2);
>>> (b, (b ++ [2/1]).ratios)
(
	[1/1 11/10 11/8 7/5 7/4 77/40],
	[11/10 5/4 56/55 5/4 11/10 80/77]
)
```

The _n=2_ combination product set of
[1 5 7 11](https://en.xen.wiki/w/1-5-7-11_hexany),
with _o=3_ (tritave-reduced):

```
>>> let a = [1 5 7 11];
>>> let b = a.combinationProductSet(2, 3/1);
>>> (b, (b ++ [3/1]).ratios)
(
	[1/1 11/9 7/5 77/45 11/5 7/3],
	[11/9 63/55 11/9 9/7 35/33 9/7]
)

>>> let r = [11/9 35/27 5/3 55/27 7/3 77/27];
>>> (r / 5/3).octaveReduce(3/1)
[11/5 7/3 1/1 11/9 7/5 77/45]

>>> let r = [1/1 11/9 7/5 77/45 11/5 7/3];
>>> let o = 3/1;
>>> RatioTuning('', '', r, o).modeList
[
	1/1 11/9   7/5   77/45 11/5   7/3;
	1/1 63/55  7/5    9/5  21/11 27/11;
	1/1 11/9  11/7    5/3  15/7  55/21;
	1/1  9/7  15/11 135/77 15/7  27/11;
	1/1 35/33 15/11   5/3  21/11  7/3;
	1/1  9/7  11/7    9/5  11/5  99/35
]
```

The _n=4_ combination product set of _1 3 5 7 11_:

```
>>> [1 3 5 7 11].combinationProductSet(4)
[1/1 11/10 11/8 11/7 11/6]
```

Draw the _n=2_ combination product set of _1 3 5 7 11_:

~~~spl svg=A
RatioTuning(
	[1L 3L 5L 7L 11L]
	.combinationProductSet(2L)
).tuningLatticeGraph
~~~

![](Help/Image/combinationProductSet-A.svg)

Draw the _n=3_ combination product set of _1 3 5 7 11_:

~~~spl svg=B
RatioTuning(
	[1L 3L 5L 7L 11L]
	.combinationProductSet(3L)
).tuningLatticeGraph
~~~

![](Help/Image/combinationProductSet-B.svg)

A worked example:

```
>>> [1 3 5 7].subsets { :each |
>>> 	each.size = 2
>>> }
[1 3; 1 5; 3 5; 1 7; 3 7; 5 7]

>>> [1 3; 1 5; 3 5; 1 7; 3 7; 5 7]
>>> .collect(product/1)
[3 5 15 7 21 35]

>>> [3 5 15 7 21 35] / 3
[1 5/3 5 7/3 7 35/3]

>>> [1 5/3 5 7/3 7 35/3].octaveReduce
[1/1 5/3 5/4 7/6 7/4 35/24]

>>> [1/1 5/3 5/4 7/6 7/4 35/24].sort!
[1/1 7/6 5/4 35/24 5/3 7/4]
```

* * *

See also: eulerFokkerGenus, nub, octaveReduce, product, subsets, tuningLatticeGraph

Guides: Tuning Functions, Xenharmonic Functions

References:
_Anaphoria_
[1](https://anaphoria.com/wilsoncps.html),
_Xenharmonic_
[1](https://en.xen.wiki/w/Combination_product_set)
