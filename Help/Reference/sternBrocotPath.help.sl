# sternBrocotPath

- _sternBrocotPath(n/d)_

Answer the path from the fraction _n/d_ to the root of the Stern-Brocot tree.

Path from _23/16_:

```
>>> 23/16.sternBrocotPath
[23/16 13/9 10/7 7/5 4/3 3/2 2/1 1/1]
```

To give the path _to_ the indicated fraction use `reverse`:

```
>>> 23/16.sternBrocotPath.reverse
[1/1 2/1 3/2 4/3 7/5 10/7 13/9 23/16]
```

The length of the path is equal to the `sternBrocotLevel`:

```
>>> 23/16.sternBrocotLevel
8

>>> 23/16.sternBrocotPath.size
8
```

Paths from levels five, seven, eight and nine:

```
>>> 3/7.sternBrocotPath
[3/7 2/5 1/3 1/2 1/1]

>>> 5/17.sternBrocotPath
[5/17 3/10 2/7 1/4 1/3 1/2 1/1]

>>> 18/13.sternBrocotPath
[18/13 11/8 7/5 4/3 3/2 2/1 1/1]

>>> 5/19.sternBrocotPath
[5/19 4/15 3/11 2/7 1/4 1/3 1/2 1/1]

>>> 23/39.sternBrocotPath
[23/39 13/22 10/17 7/12 4/7 3/5 2/3 1/2 1/1]

>>> 25/43.sternBrocotPath
[25/43 18/31 11/19 7/12 4/7 3/5 2/3 1/2 1/1]
```

A longer path:

```
>>> 11787/20000.sternBrocotLevel
25

>>> 11787/20000.sternBrocotPath
[
	11787/20000
	8677/14723
	5567/9446
	3110/5277
	2457/4169
	1804/3061
	1151/1953
	653/1108
	498/845
	343/582
	188/319
	155/263
	122/207
	89/151
	56/95
	33/56
	23/39
	13/22
	10/17
	7/12
	4/7
	3/5
	2/3
	1/2
	1/1
]
```

* * *

See also: sternBrocotChildren, sternBrocotLevel, sternBrocotParent, sternBrocotTree

Guides: Mathematical Sequences
