# Float64Array

- _Float64Array(n, x=0.0)_
- _Float64Array([x₁ x₂ …])_

A `Float64Array` is an array whose elements are Ieee 64-bit floating point values.
Unlike a `List`, a `Float64Array` is of fixed size.

In the `List` case,
answer a `Float64Array` initialized to _[x, …]_:

```
>>> let l = [1.0 2.0 3.0 4.0 5.0];
>>> let a = Float64Array(l);
>>> (
>>> 	l.elementType,
>>> 	a.isFloat64Array,
>>> 	a.size,
>>> 	List(a)
>>> )
(
	'Float',
	true,
	5,
	[1.0 2.0 3.0 4.0 5.0]
)
```

At matrices and arrays:

```
>>> Float64Array[1 2 3; 4 5 6]
[
	Float64Array[1 2 3],
	Float64Array[4 5 6]
]

>>> Float64Array[1 2; 3 4:; 5 6; 7 8]
[
	[
		Float64Array[1 2],
		Float64Array[3 4]
	],
	[
		Float64Array[5 6],
		Float64Array[7 8]
	]
]
```

Little-endian encodings of small integers:

```
>>> Float64Array[1 3 5 7 9]
>>> .encode(true)
ByteArray[
	  0   0   0   0   0   0 240  63
	  0   0   0   0   0   0   8  64
	  0   0   0   0   0   0  20  64
	  0   0   0   0   0   0  28  64
	  0   0   0   0   0   0  34  64
]
```

Zero `Float64Array` of _n_ places:

```
>>> 5L.zeroFloat64Array
Float64Array[0.0 0.0 0.0 0.0 0.0]
```

Mutate array:

```
>>> let a = 5L.zeroFloat64Array;
>>> let b = a.put!(3L, -3.0);
>>> (a, b)
(
	Float64Array[0.0 0.0 -3.0 0.0 0.0],
	-3.0
)
```

Species:

```
>>> Float64Array[1.0 2.0 3.0].species
zeroFloat64Array/1
```

* * *

See also: ByteArray, List, Float32Array, encode

Guides: Vector Functions

References:
_Tc39_
[1](https://tc39.es/ecma262/multipage/indexed-collections.html#table-49)

Categories: Collection, Type
