# highBitOfByte

- _highBitOfByte(n)_

Answer the high bit of the integer _n_ in the range (0, 255).

At `Integer`:

```
>>> 32L.highBitOfByte
6L

>>> 128.highBitOfByte
8
```

Consults a lookup table,
OEIS [A029837](https://oeis.org/A029837):

```
>>> system.highBitPerByteTable
>>> .first(32)
[
	0 1 2 2 3 3 3 3
	4 4 4 4 4 4 4 4
	5 5 5 5 5 5 5 5
	5 5 5 5 5 5 5 5
]
```

* * *

See also: highBit, highBitOfInteger, highBitPerByteTable

Guides: Bitwise Functions
