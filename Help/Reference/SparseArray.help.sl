# SparseArray

- _SparseArray([[i₁ j₁] -> x₁, …], ⍴, y)_

`normalArray` answers the `List` array form of the sparse array.
`size` answers the first element of the `shape`.

Construct a sparse matrix with values at only a few specified positions:

```
>>> let s = SparseArray[
>>> 	[1L 1L] -> 1L,
>>> 	[2L 2L] -> 2L,
>>> 	[3L 3L] -> 3L,
>>> 	[1L 3L] -> 4L
>>> ];
>>> (
>>> 	s.linearIndexMap,
>>> 	s.normalArray,
>>> 	s.shape,
>>> 	s.rank,
>>> 	s.depth,
>>> 	s.isMatrix,
>>> 	s.unspecifiedValue,
>>> 	s.sum
>>> )
(
	Map[1L 1L; 5L 2L; 9L 3L; 3L 4L],
	[
		1L 0L 4L;
		0L 2L 0L;
		0L 0L 3L
	],
	[3L 3L],
	2L,
	3L,
	true,
	0L,
	10L
)
```

Make a large sparse vector:

```
>>> let s = SparseArray(
>>> 	1L:10L.collect { :i |
>>> 		[2L ^ i] -> 1L
>>> 	}
>>> );
>>> (s.shape, s.sum, s[4L])
([1024L], 10L, 1L)
```

Make a large sparse matrix:

```
>>> let s = SparseArray(
>>> 	1L:10L.collect { :i |
>>> 		[2L ^ i, 3L ^ i + i] -> 1L
>>> 	}
>>> );
>>> (s.shape, s.sum)
([1024L 59059L], 10L)
```

Construct a tridiagonal matrix using patterns for indices:

```
>>> let k = 5L;
>>> let t = { :i :j |
>>> 	((i - j).abs = 1L).if {
>>> 		[[i j] -> 1L, [i i] -> -2L]
>>> 	} {
>>> 		[i i] -> -2L
>>> 	}
>>> }.table(1L:k, 1L:k);
>>> let s = SparseArray(t.flatten);
>>> (s.shape, s.normalArray, s.sum)
(
	[5 5],
	[
		-2  1  0  0  0;
		 1 -2  1  0  0;
		 0  1 -2  1  0;
		 0  0  1 -2  1;
		 0  0  0  1 -2
	],
	-2
)
```

Make a sparse diagonal matrix:

```
>>> let k = 100L;
>>> let r = Sfc32(367814);
>>> let d = r.randomReal([0.0 1.0], [k]);
>>> let l = 1L:k.collect { :i | [i i] -> d[i] };
>>> let s = SparseArray(l);
>>> (
>>> 	s.shape,
>>> 	s.specifiedElementCount,
>>> 	d.sum,
>>> 	s.sum
>>> )
(
	[100L 100L],
	100L,
	47.556,
	47.556
)
```

Convert an ordinary matrix into a sparse matrix:

```
>>> let l = [1L 0L 0L; 1L 2L 0L; 1L 2L 3L];
>>> let s = l.arrayToSparseArray(0L);
>>> (
>>> 	s.shape,
>>> 	s.specifiedElementCount,
>>> 	s.arrayRules,
>>> 	s.normalArray,
>>> 	s.sum
>>> )
(
	[3 3],
	6,
	[
		[1 1] -> 1,
		[2 1] -> 1,
		[2 2] -> 2,
		[3 1] -> 1,
		[3 2] -> 2,
		[3 3] -> 3
	],
	[
		1 0 0;
		1 2 0;
		1 2 3
	],
	10
)
```

Make a rank-4 sparse tensor with values at random positions:

```
>>> let r = Sfc32(367114);
>>> let l = 1L:10L.collect { :i |
>>> 	r.randomInteger([1L 2L], [4L]) -> i
>>> };
>>> let s = SparseArray(l);
>>> (
>>> 	s.shape,
>>> 	s.specifiedElementCount,
>>> 	s.normalArray,
>>> 	s.arrayRules
>>> )
(
	[2 2 2 2],
	9,
	[
		[7 10; 8 0:; 0 9; 3 6],
		[4 0; 0 5:; 0 0; 0 1]
	],
	[
		[2 2 2 2] -> 1,
		[1 2 2 1] -> 3,
		[2 1 1 1] -> 4,
		[2 1 2 2] -> 5,
		[1 2 2 2] -> 6,
		[1 1 1 1] -> 7,
		[1 1 2 1] -> 8,
		[1 2 1 2] -> 9,
		[1 1 1 2] -> 10
	]
)
```

Create a list with a single nonzero element:

```
>>> SparseArray([[10L] -> 1L], [19L], 0L)
>>> .normalArray
[
	0 0 0 0 0 0 0 0 0
	1
	0 0 0 0 0 0 0 0 0
]
```

Create a matrix with a single nonzero element:

```
>>> SparseArray([[3L 3L] -> 1L], [5L 5L], 0L)
>>> .normalArray
[
	0 0 0 0 0;
	0 0 0 0 0;
	0 0 1 0 0;
	0 0 0 0 0;
	0 0 0 0 0
]
```

`at` at a `SparseArray` matrix answers a `SparseArray` vector,
`at` at a `SparseArray` vector answers the item:

```
>>> let l = [3 3].iota;
>>> let s = l.arrayToSparseArray(0L);
>>> (
>>> 	l.at(2),
>>> 	s.at(2).normalArray,
>>> 	l.atPath([2 2]),
>>> 	s.atPath([2L 2L])
>>> )
([4 5 6], [4 5 6], 5, 5)
```

Sparse identity matrix:

```
>>> [3 5].sparseIdentityMatrix
SparseArray(
	[[1 1] -> 1, [2 2] -> 1, [3 3] -> 1],
	[3 5],
	0
)
```

Scalar multiplication of a sparse array:

```
>>> let l = [[218904 789134] -> 1];
>>> let s = SparseArray(l);
>>> (s.shape.product, (s * 2).arrayRules)
(172744589136, [[218904, 789134] -> 2])
```

`nonZeroValues` answers the specified values,
and `nonZeroPositions` answers the indices of the specified values:

```
>>> let m = [0 0 0 4; 1 0 0 0; 3 0 2 2];
>>> let a = m.arrayToSparseArray(0);
>>> (a.nonZeroValues, a.nonZeroPositions)
(
	[4 1 3 2 2],
	[1 4; 2 1; 3 1; 3 3; 3 4]
)
```

Plot a list of rules:

~~~spl svg=A
SparseArray([[1L] -> 2, [10L] -> 7, [3L] -> 2])
.normalArray
.linePlot
~~~

![](Help/Image/SparseArray-A.svg)

* * *

See also: List, Map, arrayRules, shape

Guides: Array Functions, Collection Functions

References:
_Mathematica_
[1](https://reference.wolfram.com/language/ref/SparseArray.html)
_W_
[1](https://en.wikipedia.org/wiki/Sparse_matrix)
