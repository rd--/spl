# fullStopFullStop

- _(i .. j)_
- _(i, j .. k)_
- _(i .. j; k)_

Full stop full stop is a syntax token, it is not an operator.

It forms a part of `Range Syntax`.

The notation _(i .. j)_ creates a `Range` from _i_ to _j_ by `one`:

```
>>> (1 .. 9)
Range(1, 9, 1)
```

Threads over lists:

```
>>> ([1 3 5] .. [5 6 7 8])
[1:5, 3:6, 5:7, 1:8]
```

The notation _(i, j .. k)_ creates a `Range` from _i_ to _k_ with step size _j-i_:

```
>>> (1, 3 .. 9)
Range(1, 9, 2)
```

The notation _[i .. j]_ creates a `List` with elements from _i_ to _j_:

```
>>> [1 .. 9]
[1 2 3 4 5 6 7 8 9]

>>> [1, 3 .. 9]
[1 3 5 7 9]
```

* * *

See also: Interval, Range, --, colon

Guides: Range Syntax

Unicode: U+2026 … Horizontal Ellipsis

Categories: Syntax
