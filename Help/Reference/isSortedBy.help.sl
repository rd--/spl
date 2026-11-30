# isSortedBy

- _isSortedBy([x₁ x₂ …], f/2)_

Answer `true` if the sequence _x_ is sorted by the function _f_, else `false`.
Alias for the binary form of `isSorted`.

At `List`:

```
>>> [11, 9 .. 1].isSortedBy(>)
true
```

With literal sort block:

```
>>> [11, 9 .. 1].isSortedBy { :i :j |
>>> 	i > j
>>> }
true
```

At `Range`:

```
>>> 9:1:-1.isSortedBy(>)
true

>>> 9:1:-1.isSortedBy { :i :j | i > j }
true
```

Specify `>` as the ordering function:

```
>>> [4 3 2 1].isSortedBy(>)
true
```

Use `<=` or `>=` to allow repeated elements:

```
>>> [4 3 3 2 1 1]
>>> .isSortedBy(>=)
true

>>> [1 2 2 3 4 5 5]
>>> .isSortedBy(<=)
true
```

* * *

See also: isSorted, sort, sorted

Guides: Predicate Functions, Sort Functions

References:
_Mathematica_
[1](https://reference.wolfram.com/language/ref/OrderedQ.html),
_Mathworks_
[1](https://mathworks.com/help/matlab/ref/issorted.html)
