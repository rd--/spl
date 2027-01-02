# hash

- _hash(x, s=2166136261, m='Murmur')_

Answer an integer hash code for the string _s_,
given the seed _k_,
using the _Murmur_ hash algorithm.

```
>>> 'abcdef'.hash(0, 'Murmur')
1635893381
```

Similar strings answer dissimilar hashes:

```
>>> 'abcdee'.hash(0, 'Murmur')
3148632784
```

Hashes of the first six letters of the alphabet:

```
>>> List'abcdef'.collect { :x |
>>> 	x.hash(0, 'Murmur')
>>> }
[
	1009084850
	2514386435
	3778205279
	655955059
	1701593959
	728008763
]
```

Hash an integer by converting to a string:

```
>>> let n = 1987L;
>>> let w = n.inEnglishWords;
>>> let s = n.integerString;
>>> (
>>> 	w.contractTo(30),
>>> 	w.hash(0, 'Murmur'),
>>> 	s,
>>> 	s.hash(0, 'Murmur')
>>> )
(
	'one thousand, ... eighty-seven',
	2498404500,
	'1987',
	4279586856
)
```

* * *

See also: String, crc16, digest, fnv1aHash, murmurHash

Guides: String Functions

References:
_Mathematica_
[1](https://mathworld.wolfram.com/HashFunction.html)
[2](https://reference.wolfram.com/language/ref/Hash.html),
_W_
[1](https://en.wikipedia.org/wiki/Hash_function)
[1](https://en.wikipedia.org/wiki/MurmurHash)
