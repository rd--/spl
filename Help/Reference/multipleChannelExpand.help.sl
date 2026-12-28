# multipleChannelExpand

- _multipleChannelExpand(x)_

Apply the SuperCollider _multiple-channel expansion_ rules to the object _x_.

At `List`:

```
>>> [].multipleChannelExpand
[
	[]
]

>>> [1, 2, 3, 4, 5]
>>> .multipleChannelExpand
[
	[1, 2, 3, 4, 5]
]

>>> [[1], [2], [3], [4], [5]]
>>> .multipleChannelExpand
[
	[1, 2, 3, 4, 5]
]

>>> [[1, 2], [3, 4, 5]]
>>> .multipleChannelExpand
[
	[1, 3],
	[2, 4],
	[1, 5]
]

>>> [0, [1, 2], [3, 4, 5]]
>>> .multipleChannelExpand
[
	[0, 1, 3],
	[0, 2, 4],
	[0, 1, 5]
]
```

Written using array notation:

```
>>> [1 2; 3 4 5]
>>> .multipleChannelExpand
[
	1 3;
	2 4;
	1 5
]

>>> [1 2; 3 4 5; 6]
>>> .multipleChannelExpand
[
	1 3 6;
	2 4 6;
	1 5 6
]
```

Compare to `recycle`:

```
>>> [1 2; 3 4 5].recycle
[1 2 1; 3 4 5]

>>> [1 2; 3 4 5; 6]
>>> .recycle
[1 2 1; 3 4 5; 6 6 6]
```

Note that the innermost arrays are not copied:

```
>>> let a = [1, 2];
>>> let b = [
>>> 	[
>>> 		[a, 5],
>>> 		[a, 10]
>>> 	],
>>> 	[
>>> 		[a, 50, 60]
>>> 	]
>>> ];
>>> let c = b.multipleChannelExpand;
>>> a[1] := -1;
>>> c
[
	[
		[[-1, 2], 5],
		[[-1, 2], 50, 60]
	],
	[
		[[-1, 2], 10],
		[[-1, 2], 50, 60]
	]
]
```

At `Dictionary`:

```
>>> (x: 1, y: 2, z: 3)
>>> .multipleChannelExpand
[
	(x: 1, y: 2, z: 3)
]

>>> (x: 1, y: [2 3])
>>> .multipleChannelExpand
[
	(x: 1, y: 2),
	(x: 1, y: 3)
]

>>> (x: 1, y: [2 3], z: [4 5 6])
>>> .multipleChannelExpand
[
	(x: 1, y: 2, z: 4),
	(x: 1, y: 3, z: 5),
	(x: 1, y: 2, z: 6)
]

>>> (w: [1 2], x: [3 4 5], y: 6)
>>> .multipleChannelExpand
[
	(w: 1, x: 3, y: 6),
	(w: 2, x: 4, y: 6),
	(w: 1, x: 5, y: 6)
]
```

* * *

See also: atWrap, extendWrap, impliedShape, nest, recycle, size

Guides: Array Functions, List Functions, SuperCollider Functions

References:
_SuperCollider_
[1](https://doc.sccode.org/Classes/Array.html#-flop)
