# put!

- _put!(c, i, x)_

Store the object _x_ at index of key _i_ of the indexable of keyed collection _c_.
If the collection does not have indexed variables,
or if the argument is not a valid index,
then report an error.
Answer _x_.

At `List`:

```
>>> let c = [1 2 3];
>>> let x = c.put!(2, -2);
>>> (x, c)
(-2, [1 -2 3])
```

At `Record`:

```
>>> let c = (x: 1, y: 2, z: 3);
>>> let x = c.put!('y', -2);
>>> (x, c)
(-2, (x: 1, y: -2, z: 3))
```

In the dictionary case,
the index, or key, must be valid there does not have to be an existing entry:

```
>>> let c = (x: 1, z: 3);
>>> let x = c.put!('y', -2);
>>> (x, c)
(-2, (x: 1, y: -2, z: 3))
```

There is `Put Syntax` for mutating indexed values:

```
>>> let c = [1 2 3];
>>> let x = c[2] := -2;
>>> (x, c)
(-2, [1 -2 3])

>>> let c = (x: 1, y: 2, z: 3);
>>> let x = c['y'] := -2;
>>> (x, c)
(-2, (x: 1, y: -2, z: 3))
```

At `ByteArray`:

```
>>> let a = ByteArray[1 2 3 4 5 6];
>>> let b = a.put!(3, 0);
>>> let c = a.putByte!(6, 0);
>>> (a, b, c)
(ByteArray[1 2 0 4 5 0], 0, 0)
```

Copying form:

```
>>> (a: 1, b: 2).put('c', 3)
(a: 1, b: 2, c: 3)
```

* * *

See also: at, atPathPut, size

Guides: Dictionary Functions, List Functions, Property Write Syntax, Put Syntax

References:
_Mathematica_
[1](https://reference.wolfram.com/language/ref/AssociateTo.html),
_Smalltalk_
5.7.2.5

Categories: Accessing
