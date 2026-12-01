# lowBitPerByteTable

- _lowBitPerByteTable(system)_

Answer a list that contains the index of the lowest set bit of the integers between 1 and 255.

The initial terms of the ruler function,
OEIS [A001511](https://oeis.org/A001511):

```
>>> system.lowBitPerByteTable
[
	1 2 1 3 1 2 1 4 1 2 1 3 1 2 1 5 1 2 1 3
	1 2 1 4 1 2 1 3 1 2 1 6 1 2 1 3 1 2 1 4
	1 2 1 3 1 2 1 5 1 2 1 3 1 2 1 4 1 2 1 3
	1 2 1 7 1 2 1 3 1 2 1 4 1 2 1 3 1 2 1 5
	1 2 1 3 1 2 1 4 1 2 1 3 1 2 1 6 1 2 1 3
	1 2 1 4 1 2 1 3 1 2 1 5 1 2 1 3 1 2 1 4
	1 2 1 3 1 2 1 8 1 2 1 3 1 2 1 4 1 2 1 3
	1 2 1 5 1 2 1 3 1 2 1 4 1 2 1 3 1 2 1 6
	1 2 1 3 1 2 1 4 1 2 1 3 1 2 1 5 1 2 1 3
	1 2 1 4 1 2 1 3 1 2 1 7 1 2 1 3 1 2 1 4
	1 2 1 3 1 2 1 5 1 2 1 3 1 2 1 4 1 2 1 3
	1 2 1 6 1 2 1 3 1 2 1 4 1 2 1 3 1 2 1 5
	1 2 1 3 1 2 1 4 1 2 1 3 1 2 1
]

>>> let n = 1:20;
>>> (2 * n).integerExponent(2)
[1 2 1 3 1 2 1 4 1 2 1 3 1 2 1 5 1 2 1 3]
```

Draw low bit per byte table:

~~~spl svg=A oeis=A001511
system.lowBitPerByteTable
.take(128).discretePlot
~~~

![](Help/Image/lowBitPerByteTable-A.svg)

* * *

See also: highBitPerByteTable, integerExponent

Guides: Bitwise Functions
