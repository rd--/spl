# allBinaryTrees

- _allBinaryTrees(n)_

Answer a list of all proper binary trees with _n+1_ leaves.

Binary trees are counted by the Catalan numbers:

```
>>> 1:7.collect { :n |
>>> 	n.allBinaryTrees.size
>>> }
[1 2 5 14 42 132 429]

>>> 1:7.catalanNumber
[1 2 5 14 42 132 429]
```

All _n=4_ binary trees:

```
>>> 4.allBinaryTrees
>>> .collect { :t |
>>> 	let n = 1;
>>> 	t.do { :x |
>>> 		x.isEmpty.ifTrue {
>>> 			x.value := n;
>>> 			n := n + 1
>>> 		}
>>> 	};
>>> 	List(t)
>>> }
[
	[1, [2, [3, [4, 5]]]],
	[1, [2, [[3, 4], 5]]],
	[1, [[2, 3], [4, 5]]],
	[1, [[2, [3, 4]], 5]],
	[1, [[[2, 3], 4], 5]],
	[[1, 2], [3, [4, 5]]],
	[[1, 2], [[3, 4], 5]],
	[[1, [2, 3]], [4, 5]],
	[[[1, 2], 3], [4, 5]],
	[[1, [2, [3, 4]]], 5],
	[[1, [[2, 3], 4]], 5],
	[[[1, 2], [3, 4]], 5],
	[[[1, [2, 3]], 4], 5],
	[[[[1, 2], 3], 4], 5]
]

>>> 4.allBinaryTrees
>>> .collect(depth/1) - 1
[4 4 3 4 4 3 3 3 3 4 4 3 4 4]
```

A randomly selected _n=7_ binary tree:

~~~spl svg=A
let r = Sfc32(368721);
7.allBinaryTrees
.randomChoice(r, [])
.treePlot
~~~

![](Help/Image/allBinaryTrees-A.svg)

* * *

See also: Tree, completeKaryTree

Guides: Tree Functions

References:
_Mathematica_
[1](https://mathworld.wolfram.com/BinaryTree.html),
_W_
[1](https://en.wikipedia.org/wiki/Binary_tree)
