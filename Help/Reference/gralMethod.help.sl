# gralMethod

- _gralMethod(g, h)_

Answer a table implementing the _Gral_ method of Erv Wilson,
given generator _g_ and period _h_,
for keyboard mapping and finding moments of symmetry.
Columns are _Left,Right,Mediant,a,b,c,d,s,t_.

Table for _g=11_ and _h=19_:

```
>>> sternBrocotLevel(11/19)
7

>>> gralMethod(11/1, 19/1)
[
	0/1  1/0  1/1  0 1 1  0 19/1 11/1;
	0/1  1/1  1/2  0 1 1  1  8/1 11/1;
	1/2  1/1  2/3  1 1 2  1  8/1  3/1;
	1/2  2/3  3/5  1 2 2  3  5/1  3/1;
	1/2  3/5  4/7  1 3 2  5  2/1  3/1;
	4/7  3/5  7/12 4 3 7  5  2/1  1/1;
	4/7 7/12 11/19 4 7 7 12  1/1  1/1
]
```

Table for _g=10_ and _h=17_:

```
>>> sternBrocotLevel(10/17)
7

>>> gralMethod(10/1, 17/1)
[
	 0/1 1/0  1/1  0 1  1 0 17/1 10/1;
	 0/1 1/1  1/2  0 1  1 1  7/1 10/1;
	 1/2 1/1  2/3  1 1  2 1  7/1  3/1;
	 1/2 2/3  3/5  1 2  2 3  4/1  3/1;
	 1/2 3/5  4/7  1 3  2 5  1/1  3/1;
	 4/7 3/5  7/12 4 3  7 5  1/1  2/1;
	7/12 3/5 10/17 7 3 12 5  1/1  1/1
]
```

Table for _g=18_ and _h=31_:

```
>>> sternBrocotLevel(18/31)
8

>>> gralMethod(18/1, 31/1)
[
	 0/1  1/0   1/1   0  1  1  0 31/1 18/1;
	 0/1  1/1   1/2   0  1  1  1 13/1 18/1;
	 1/2  1/1   2/3   1  1  2  1 13/1  5/1;
	 1/2  2/3   3/5   1  2  2  3  8/1  5/1;
	 1/2  3/5   4/7   1  3  2  5  3/1  5/1;
	 4/7  3/5   7/12  4  3  7  5  3/1  2/1;
	 4/7  7/12 11/19  4  7  7 12  1/1  2/1;
	11/19 7/12 18/31 11  7 19 12  1/1  1/1
]
```

Table for _g=25_ and _h=43_:

```
>>> sternBrocotLevel(25/43)
9

>>> gralMethod(25/1, 43/1)
[
	 0/1  1/0   1/1   0 1  1  0 43/1 25/1;
	 0/1  1/1   1/2   0 1  1  1 18/1 25/1;
	 1/2  1/1   2/3   1 1  2  1 18/1  7/1;
	 1/2  2/3   3/5   1 2  2  3 11/1  7/1;
	 1/2  3/5   4/7   1 3  2  5  4/1  7/1;
	 4/7  3/5   7/12  4 3  7  5  4/1  3/1;
	 4/7  7/12 11/19  4 7  7 12  1/1  3/1;
	11/19 7/12 18/31 11 7 19 12  1/1  2/1;
	18/31 7/12 25/43 18 7 31 12  1/1  1/1
]
```

First eleven rows of table for _g=707.22_ and _h=1200.0_:

```
>>> sternBrocotLevel(70722/120000)
25

>>> gralMethod(70722/100, 1200/1)
>>> .submatrix(1:11, 1:7)
[
	 0/1   1/0   1/1   0  1  1  0;
	 0/1   1/1   1/2   0  1  1  1;
	 1/2   1/1   2/3   1  1  2  1;
	 1/2   2/3   3/5   1  2  2  3;
	 1/2   3/5   4/7   1  3  2  5;
	 4/7   3/5   7/12  4  3  7  5;
	 7/12  3/5  10/17  7  3 12  5;
	10/17  3/5  13/22 10  3 17  5;
	10/17 13/22 23/39 10 13 17 22;
	10/17 23/39 33/56 10 23 17 39;
	33/56 23/39 56/95 33 23 56 39
]

>>> gralMethod(70722/100, 1200/1)
>>> .submatrix(1:11, 8:9)
>>> .FloatMatrix
[
	1200.00 707.22;
	 492.78 707.22;
	 492.78 214.44;
	 278.34 214.44;
	  63.90 214.44;
	  63.90 150.54;
	  63.90  86.64;
	  63.90  22.74;
	  41.16  22.74;
	  18.42  22.74;
	  18.42   4.32
]
```

* * *

See also: sternBrocotBoundaryPath

Guides: Mathematical Sequences, Xenharmonic Functions

References:
_Anaphoria_
[1](https://www.anaphoria.com/DiophantineTripletsTEMPER.pdf)
[2](https://www.anaphoria.com/DiophantineTripletsRECURR.pdf),
_Xenharmonic_
[1](https://en.xen.wiki/w/Gral_method)

Further Reading: Ratan 2026
