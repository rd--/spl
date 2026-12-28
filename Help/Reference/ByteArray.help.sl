# ByteArray

- _ByteArray(n, x=0)_
- _ByteArray([b₁ b₂ …])_

`ByteArray` is a `Type` holding an array whose elements are integers between 0 and 255.
Unlike a `List`, a `ByteArray` is of fixed size.

The binary form answers a `ByteArray` of _n_ places,
each initialized to _x_.

```
>>> ByteArray(5, 0)
ByteArray[0 0 0 0 0]
```

At `List`,
answer a `ByteArray` with the specified bytes:

```
>>> ByteArray[1 2 3 4 5]
ByteArray[1 2 3 4 5]

>>> ByteArray[1 1 1 3 3 5]
>>> .base64Encode
'AQEBAwMF'
```

At `Range`:

```
>>> ByteArray(1:5)
ByteArray[1 2 3 4 5]
```

At `String`, alias for `utf8ByteArray`:

```
>>> ByteArray'Mačiūnas'
ByteArray[
	77 97 196 141 105 197 171 110 97 115
]

>>> List'Mačiūnas'
['M' 'a' 'č' 'i' 'ū' 'n' 'a' 's']
```

`ByteArray` implements `At`,
note that the answer is an `Integer` value,
not a `Float`:

```
>>> let a = ByteArray[1L 3L 5L 7L];
>>> (a.at(3L), a.atWrap(15L), 15L % 4L)
(5L, 5L, 3L)
```

`ByteArray` implements `Collection`:

```
>>> ByteArray[1 3 5 7].collect(square/1)
ByteArray[1 9 25 49]
```

`ByteArray` implements `Sequence`:

```
>>> ByteArray[1 3 5 7] ^ 2
ByteArray[1 9 25 49]

>>> let a = ByteArray[1 3 5 7];
>>> let b = ByteArray[2 2 2 2];
>>> a ^ b
ByteArray[1 9 25 49]
```

`ByteArray` implements `Sequence`:

```
>>> ByteArray[1 3 5 7 9]
>>> .last(3)
ByteArray[5 7 9]
```

The inverse of `ByteArray` at `List` is `List`:

```
>>> ByteArray[1.0 3.0 5.0 7.0 9.0]
>>> .List
[1.0 3.0 5.0 7.0 9.0]
```

Get the length of a `ByteArray`:

```
>>> ByteArray(1:32)
>>> .size
32L
```

Reverse a `ByteArray`, in-place or copying:

```
>>> let a = ByteArray[1 2 3 4 5];
>>> let b = a.reverse!;
>>> (b, a == b)
(ByteArray[5 4 3 2 1], true)

>>> let a = ByteArray[1 2 3 4 5];
>>> let b = a.reverse;
>>> (b, a == b)
(ByteArray[5 4 3 2 1], false)
```

* * *

See also: List, Float64Array

Guides: Array Functions, Collection Functions

References:
_Mathematica_
[1](https://reference.wolfram.com/language/ref/ByteArray.html),
_Python_
[1](https://docs.python.org/3/builtins/stdtypes.html#bytearray),
_Smalltalk_
5.7.1.5
5.7.15,
_Tc39_
[1](https://tc39.es/ecma262/multipage/indexed-collections.html#table-49)

Categories: Collection, Type
