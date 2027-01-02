# recurrenceTable

- _recurrenceTable(f/2, i, n)_

Answer a list of _n_ places given a recurrence function _f_ and an initial sequence _i_.

Solve an initial-value problem for a first-order difference equation:

```
>>> { :a :n |
>>> 	3L * a[n - 1L]
>>> }.recurrenceTable([7L], 10L)
[
	   7     21     63    189    567
	1701   5103  15309  45927 137781
]
```

Find the first few Fibonacci numbers:

```
>>> { :a :n |
>>> 	a[n - 1L] + a[n - 2L]
>>> }.recurrenceTable([1L 1L], 10L)
[1 1 2 3 5 8 13 21 34 55]
```

Linear ordinary difference equation with exact coefficients:

```
>>> { :a :n |
>>> 	2 * a[n - 1] + 1
>>> }.recurrenceTable([7], 8)
[7 15 31 63 127 255 511 1023]

>>> { :a :n |
>>> 	(3 * (n - 2) * a[n - 1])
>>> 	+
>>> 	(5 * a[n - 2])
>>> }.recurrenceTable([1 1], 10)
[
	1 1 8 53
	517 6469 99620 1825505
	38833705 941136445
]
```

Nonlinear ordinary difference equation with inexact coefficients:

```
>>> { :a :n |
>>> 	(1.3 * (a[n - 2] ^ 2))
>>> 	+
>>> 	(5.2 * a[n - 1])
>>> }.recurrenceTable([1 2], 6)
[1 2 11.7 66.04 521.365 8380.764]
```

The Cliff random number generator:

```
>>> { :a :n |
>>> 	((a[n - 1].log * 100) % 1).abs
>>> }.recurrenceTable([0.1], 5)
[0.1 0.741491 0.090734 0.017817 0.237592]
```

Rowland’s prime-generating sequence,
OEIS [A106108](https://oeis.org/A106108):

```
>>> { :a :n |
>>> 	a[n - 1] + gcd(a[n - 1], n)
>>> }.recurrenceTable([7], 12)
[7 8 9 10 15 18 19 20 21 22 33 36]
```

_a(n-1)*a(n-2)_ of _1,3_,
OEIS [A010098](https://oeis.org/A010098):

```
>>> { :a :n |
>>> 	a[n - 1] * a[n - 2]
>>> }.recurrenceTable([1 3], 9)
[1 3 3 9 27 243 6561 1594323 10460353203]

>>> 3 ^ 0:8.fibonacci
[1 3 3 9 27 243 6561 1594323 10460353203]
```

_a(n-1)*a(n-2)_ of _2,3_,
OEIS [A000304](https://oeis.org/A000304):

```
>>> { :a :n |
>>> 	a[n - 1] * a[n - 2]
>>> }.recurrenceTable([2 3], 8)
[2 3 6 18 108 1944 209952 408146688]
```

_k_ appears _k_ times,
OEIS [A002024](https://oeis.org/A002024),
and the variant adding two in place of one,
OEIS [A070864](https://oeis.org/A070864):

```
>>> { :a :n |
>>> 	1 + a[n - a[n - 1]]
>>> }.recurrenceTable([1], 20)
[1 2 2 3 3 3 4 4 4 4 5 5 5 5 5 6 6 6 6 6]

>>> { :a :n |
>>> 	2 + a[n - a[n - 1]]
>>> }.recurrenceTable([1 1], 20)
[1 1 3 3 3 5 3 5 5 5 7 5 7 5 7 7 7 9 7 9]
```

Study the evolution of a nonlinear map of the plane:

~~~spl svg=A
let p0 = [0.142857, 0.33];
{ :a :n |
	let [x, y] = a[n - 1];
	[
		(0.7 * x) + y,
		-0.7989995 + (x ^ 2.0)
	]
}.recurrenceTable([p0], 250L)
.scatterPlot
~~~

![](Help/Image/recurrenceTable-A.svg)

Study the behavior of the logistic equation:

~~~spl svg=B
let r = 3.6;
{ :a :n |
	r * a[n - 1] * (1.0 - a[n - 1])
}.recurrenceTable([1.0 / 3.0], 250L)
.scatterPlot
~~~

![](Help/Image/recurrenceTable-B.svg)

The Cliff random number generator:

~~~spl svg=C
{ :a :n |
	((a[n - 1].log * 100) % 1).abs
}.recurrenceTable([0.1], 250)
.scatterPlot
~~~

![](Help/Image/recurrenceTable-C.svg)

Find fixed points of a nonlinear recurrence equation:

~~~spl svg=D
{ :a :n |
	0.5 * a[n - 1] * (1 - a[n - 1])
}.recurrenceTable([-9 / 10], 20)
.scatterPlot
~~~

![](Help/Image/recurrenceTable-D.svg)

Next term is sum of the digits of the sum of the previous two terms,
OEIS [A030133](https://oeis.org/A030133):

~~~spl svg=E oeis=A030133
{ :a :n |
	(a[n - 1] + a[n - 2]).digitSum
}.recurrenceTable([2 1], 48).discretePlot
~~~

![](Help/Image/recurrenceTable-E.svg)

_|a(n-1)+2a(n-2)-n|_,
OEIS [A005210](https://oeis.org/A005210):

~~~spl svg=F oeis=A005210
{ :a :n |
	(a[n - 1] + (2 * a[n - 2]) - n).abs
}.recurrenceTable([1 1], 85).discretePlot
~~~

![](Help/Image/recurrenceTable-F.svg)

Rauzy’s sequence with initial values _0,1_,
OEIS [A071996](https://oeis.org/A071996):

~~~spl svg=G oeis=A071996
{ :a :n |
	let i = (n / 3).floor;
	a[i] + a[n - i]
}.recurrenceTable([0 1], 500).linePlot
~~~

![](Help/Image/recurrenceTable-G.svg)

Rauzy’s sequence with initial values _1,1_,
OEIS [A071991](https://oeis.org/A071991):

~~~spl svg=H oeis=A071991
{ :a :n |
	let i = (n / 3).floor;
	a[i] + a[n - i]
}.recurrenceTable([1 1], 65).discretePlot
~~~

![](Help/Image/recurrenceTable-H.svg)

Rauzy’s sequence with initial values _1,0_,
OEIS [A071995](https://oeis.org/A071995):

~~~spl svg=I oeis=A071995
{ :a :n |
	let i = (n / 3).floor;
	a[i] + a[n - i]
}.recurrenceTable([1 0], 65).scatterPlot
~~~

![](Help/Image/recurrenceTable-I.svg)

Each term is sum of three previous terms modulo nine,
OEIS [A107410](https://oeis.org/A107410):

~~~spl svg=J oeis=A107410
{ :a :n |
	(a[n - 1] + a[n - 2] + a[n - 3]) % 9
}.recurrenceTable([0 1 2], 65)
.discretePlot
~~~

![](Help/Image/recurrenceTable-J.svg)

Queneau’s _s-additive sequence_,
OEIS [A003044](https://oeis.org/A003044):

~~~spl svg=K oeis=A003044
{ :a :n |
	let b = a[n - 1] + 1;
	{ :break/0 |
		let c = 0;
		1.toDo(n - 1) { :i |
			(i + 1).toDo(n - 1) { :j |
				(a[i] + a[j] = b).ifTrue {
					c := c + 1
				}
			}
		};
		(c = 2).ifTrue {
			break()
		};
		b := b + 1
	}.repeatForeverWithBreak;
	b
}.recurrenceTable(
	[1 2 3 4], 56
).discretePlot
~~~

![](Help/Image/recurrenceTable-K.svg)

_a(a(n-1))+a(n+1-2*a(n-1))_,
OEIS [A070868](https://oeis.org/A070868):

~~~spl svg=L oeis=A070868
{ :a :n |
 	a[a[n - 1]] + a[n - (2 * a[n - 1]) + 1]
}.recurrenceTable([1 1], 105).linePlot
~~~

![](Help/Image/recurrenceTable-L.svg)

* * *

See also: linearRecurrence, recurrenceFilter, recurrenceMatrix, table

Guides: Integer Sequence Functions

References:
_Mathematica_
[1](https://reference.wolfram.com/language/ref/RecurrenceTable.html)
