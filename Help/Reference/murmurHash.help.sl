# murmurHash

- _murmurHash(x, s=0)_

Answer Appleby’s 32-bit Murmur-3 hash function for the string or byte array _x_,
given the seed value _s_.

```
>>> 'abcdef'.murmurHash(0)
1635893381

>>> 'String Input'.murmurHash(2166136261)
1240342483
```

Standard test cases:

```
>>> 'The quick brown fox jumps over the lazy dog'
>>> .murmurHash(0)
776_992_547

>>> 'The quick brown fox jumps over the lazy dog'
>>> .murmurHash(16b9747B28C)
799_549_133
```

* * *

See also: fnv1aHash

Guides: String Functions

References:
_W_
[1](https://en.wikipedia.org/wiki/MurmurHash)
