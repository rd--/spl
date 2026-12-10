# unsigned32BitWordList

- _unsigned32BitWordList(n)_

Answer the two unsigned 32-bit words of the byte representation of the `Float` _n_.
The words are in machine order.

```
>>> 0.0.unsigned32BitWordList
[0.0 0.0]

>>> 1.0.unsigned32BitWordList
[0.0 1072693248.0]

>>> 16b3FF00000
1072693248L

>>> 2.0.pi.unsigned32BitWordList
[1413754136.0 1075388923.0]
```

* * *

See also: byteOrdering, isLittleEndian

Guides: Floating Point Functions, System Functions
