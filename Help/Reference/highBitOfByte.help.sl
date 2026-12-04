# highBitOfByte

- _highBitOfByte(n)_

Answer the high bit of the integer _n_ in the range (0, 255).

At `Float`:

```
>>> 32.0.highBitOfByte
6L
```

At `Integer`:

```
>>> 128L.highBitOfByte
8L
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
