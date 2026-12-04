# bitCountPerByteTable

- _bitCountPerByteTable(system)_

Answer a table of the number of ones in the binary expansion of _n_,
for _n_ in _(0,255)_,
OEIS [A000120](https://oeis.org/A000120):

```
>>> system.bitCountPerByteTable
[
	0 1 1 2 1 2 2 3 1 2 2 3 2 3 3 4 1 2 2 3
	2 3 3 4 2 3 3 4 3 4 4 5 1 2 2 3 2 3 3 4
	2 3 3 4 3 4 4 5 2 3 3 4 3 4 4 5 3 4 4 5
	4 5 5 6 1 2 2 3 2 3 3 4 2 3 3 4 3 4 4 5
	2 3 3 4 3 4 4 5 3 4 4 5 4 5 5 6 2 3 3 4
	3 4 4 5 3 4 4 5 4 5 5 6 3 4 4 5 4 5 5 6
	4 5 5 6 5 6 6 7 1 2 2 3 2 3 3 4 2 3 3 4
	3 4 4 5 2 3 3 4 3 4 4 5 3 4 4 5 4 5 5 6
	2 3 3 4 3 4 4 5 3 4 4 5 4 5 5 6 3 4 4 5
	4 5 5 6 4 5 5 6 5 6 6 7 2 3 3 4 3 4 4 5
	3 4 4 5 4 5 5 6 3 4 4 5 4 5 5 6 4 5 5 6
	5 6 6 7 3 4 4 5 4 5 5 6 4 5 5 6 5 6 6 7
	4 5 5 6 5 6 6 7 5 6 6 7 6 7 7 8
]
```

The number of ones in the binary expansion of _n_,
for _n_ in _(0,255)_,
OEIS [A000120](https://oeis.org/A000120):

~~~spl svg=A oeis=A000120
system.bitCountPerByteTable
.stepPlot
~~~

![](Help/Image/bitCountPerByteTable-A.svg)

* * *

See also: digitCount, digitSum, gouldsSequence, hammingWeight, integerExponent

Guides: Bitwise Functions, Integer Functions
