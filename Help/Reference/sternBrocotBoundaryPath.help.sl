# sternBrocotBoundaryPath

- _sternBrocotBoundaryPath(n/d)_

Answer the sequence of _left,right_ bounds of path through the Stern-Brocot tree to the fraction _n/d_.
Note that the initial right-most bound is the non-standard fraction _1/0_.

The boundary path to an entry at level seven:

```
>>> sternBrocotLevel(11/19)
7

>>> sternBrocotBoundaryPath(11/19)
[
	0/1 1/0;
	0/1 1/1;
	1/2 1/1;
	1/2 2/3;
	1/2 3/5;
	4/7 3/5;
	4/7 7/12
]
```

The boundary path to an entry at level twenty-five:

```
>>> sternBrocotLevel(70722/120000)
25

>>> sternBrocotBoundaryPath(70722/120000)
[
	0/1 1/0;
	0/1 1/1;
	1/2 1/1;
	1/2 2/3;
	1/2 3/5;
	4/7 3/5;
	7/12 3/5;
	10/17 3/5;
	10/17 13/22;
	10/17 23/39;
	33/56 23/39;
	33/56 56/95;
	33/56 89/151;
	33/56 122/207;
	33/56 155/263;
	188/319 155/263;
	343/582 155/263;
	498/845 155/263;
	498/845 653/1108;
	1151/1953 653/1108;
	1804/3061 653/1108;
	2457/4169 653/1108;
	2457/4169 3110/5277;
	5567/9446 3110/5277;
	8677/14723 3110/5277
]
```

* * *

See also: gralMethod, sternBrocotLevel, sternBrocotPath, sternBrocotTree

Guides: Mathematical Sequences
