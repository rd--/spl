# addLast

- _addLast([x₁ x₂ …], y)_

Add the object _y_ to the end of the sequence _x_.
There are both copying and in-place forms.
Answer _y_.

```
>>> let a = [1];
>>> let b = a.addLast!(2);
>>> let c = a.addLast!(3);
>>> (a, b, c)
([1, 2, 3], 2, 3)
```

Append a row to a matrix:

```
>>> let m = [1 2; 3 4];
>>> m.addLast!([5 6]);
>>> m
[1 2; 3 4; 5 6]
```

Append to each row in a matrix:

```
>>> let m = [1 2; 3 4];
>>> m.do { :each | each.addLast!(0) };
>>> m
[1 2 0; 3 4 0]
```

Append a column to a matrix:

```
>>> let m = [1 2; 3 4];
>>> let c = [-1 -2];
>>> m.withIndexDo { :r :i |
>>> 	r.addLast!(c[i])
>>> };
>>> m
[1 2 -1; 3 4 -2]
```

Copying form:

```
>>> let a = [1 2 3 4];
>>> let b = a.addLast(5);
>>> (a, b)
([1 2 3 4], [1 2 3 4 5])
```

* * *

See also: add, addFirst, removeLast

Guides: List Functions

References:
_Mathematica_
[1](https://reference.wolfram.com/language/ref/AppendTo.html)
[2](https://reference.wolfram.com/language/ref/Append.html),
_Smalltalk_
5.7.18.13,
_Swift_
[1](https://developer.apple.com/documentation/swift/array/append(_:))
