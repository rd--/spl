# associationsDo

- _associationsDo(d, f/1)_

Evaluate the function _f_ with each `Association` of the dictionary _d_ as the argument.
Answers `nil`.

At `Record`:

```
>>> let list = [];
>>> (x: 1, y: 2, z: 3).associationsDo { :each |
>>> 	list.add!(each)
>>> };
>>> list
['x' -> 1, 'y' -> 2, 'z' -> 3]
```

At a `List` of associations:

```
>>> let r = 0;
>>> ['x' -> 1, 'y' -> 2, 'z' -> 3]
>>> .associationsDo { :each |
>>> 	r := r + each.value.square
>>> };
>>> r
14
```

* * *

See also: associations, do, keysAndValuesDo, keysDo, valuesDo

Guides: Iteration Functions

Categories: Enumerating
