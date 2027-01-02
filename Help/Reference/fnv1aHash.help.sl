# fnv1aHash

- _fnv1aHash(b)_

Answer the 32-Bit Fowler-Noll-Vo hash function of the byte array _b_.

```
>>> 'FNV-1a'
>>> .asciiByteArray
>>> .fnv1aHash
3973616866

>>> 'Fowler-Noll-Vo'
>>> .asciiByteArray
>>> .fnv1aHash
354390154
```

Test codes:

```
>>> ''
>>> .asciiByteArray
>>> .fnv1aHash
2166136261

>>> 16b811C9DC5
2166136261

>>> 'abc'
>>> .asciiByteArray
>>> .fnv1aHash
440920331

>>> 16b1A47E90B
440920331

>>> 'The quick brown fox jumps over the lazy dog'
>>> .asciiByteArray
>>> .fnv1aHash
76545936

>>> 16b048FFF90
76545936
```

* * *

See also: *, bitXor, crc16, hash, isBitwise, murmurHash

Guides: String Functions

References:
_IETF_
[1](https://datatracker.ietf.org/doc/html/draft-eastlake-fnv-17.html),
_W_
[1](https://en.wikipedia.org/wiki/Fowler%E2%80%93Noll%E2%80%93Vo_hash_function)
