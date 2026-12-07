# encodeFloat32

- _encodeFloat32(n, littleEndian)_

Answer a `ByteArray` that holds the 32-bit encoding of the `Float` _n_,
in _littleEndian_ format if the flag is `true`.

```
>>> 1.0.encodeFloat32(true)
ByteArray[0, 0, 128, 63]

>>> 1.0.encodeFloat32(false)
ByteArray[63, 128, 0, 0]
```

Encode `pi` and `e`:

```
>>> 1.0.pi.encodeFloat32(true)
ByteArray[219 15 73 64]

>>> 1.0.e.encodeFloat32(true)
ByteArray[84 248 45 64]
```

* * *

See also: encode, encodeFloat64, encodeInt16, encodeInt32, encodeInt8

Guides: Bitwise Functions

Categories: Encoding
