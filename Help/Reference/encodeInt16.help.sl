# encodeInt16

- _encodeInt16(n, littleEndian)_

Answer a `ByteArray` that holds the 16-bit encoding of the integer _n_,
in _littleEndian_ format if the flag is `true`.

```
>>> 1L.encodeInt16(true)
ByteArray[1 0]

>>> 1.0.encodeInt16(false)
ByteArray[0 1]
```

* * *

See also: encode, encodeFloat32, encodeFloat64, encodeInt32, encodeInt8

Guides: Bitwise Functions

Categories: Encoding
