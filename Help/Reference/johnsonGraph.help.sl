# johnsonGraph

- _johnsonGraph(n, k)_

The vertices of the Johnson graph _J(n,k)_ are the _k_-element subsets of an _n_-element set.
Vertices are adjacent when the intersection of the two vertices contains _k-1_ elements.

The vertex count is given by `binomial`:

```
>>> johnsonGraph(5, 2)
>>> .vertexCount
10

>>> binomial(5, 2)
10
```

Edge count:

```
>>> let n = 5;
>>> let k = 2;
>>> johnsonGraph(n, k)
>>> .edgeCount
30

>>> let n = 5;
>>> let k = 2;
>>> (k / 2) * (n - k) * binomial(n, k)
30
```

The (3,1)-Johnson graph,
the complete graph _K3_:

~~~spl svg=A
johnsonGraph(3, 1)
.graphPlot
~~~

![](Help/Image/johnsonGraph-A.svg)

The (4,2)-Johnson graph,
the octahedral graph,
also the 4-triangular graph:

~~~spl svg=B
johnsonGraph(4, 2)
.graphPlot
~~~

![](Help/Image/johnsonGraph-B.svg)

The (5,1)-Johnson graph,
the complete graph _K5_:

~~~spl svg=C
johnsonGraph(5, 1)
.graphPlot
~~~

![](Help/Image/johnsonGraph-C.svg)

The (5,2)-Johnson graph,
the 5-triangular graph,
also the complement of the Petersen graph,
and hence the line graph of K5:

~~~spl svg=D
johnsonGraph(5, 2)
.circularGraphPlot
~~~

![](Help/Image/johnsonGraph-D.svg)

The (6,1)-Johnson graph,
the complete graph _K6_:

~~~spl svg=E
johnsonGraph(6, 1)
.circularGraphPlot
~~~

![](Help/Image/johnsonGraph-E.svg)

The (6,3)-Johnson graph,
a tetrahedral Johnson graph:

~~~spl svg=F
johnsonGraph(6, 3)
.circularGraphPlot
~~~

![](Help/Image/johnsonGraph-F.svg)

* * *

See also: Graph, completeGraph, lineGraph, petersenGraph

Guides: Graph Functions

References:
_Mathematica_
[1](https://mathworld.wolfram.com/JohnsonGraph.html)
[2](https://mathworld.wolfram.com/TetrahedralJohnsonGraph.html),
_W_
[1](https://en.wikipedia.org/wiki/Johnson_graph)
