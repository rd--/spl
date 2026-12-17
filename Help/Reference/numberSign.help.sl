# \# (numberSign)

- _c.#_
- _x # n_

The unary case is sometimes defined to be the operator form of `size`:

```
>>> let # = { :x | x.size };
>>> [1 2 3 4 5].#
5
```

The binary case is the operator form of `replicate`:

```
>>> 1:5 # 2
[1 1 2 2 3 3 4 4 5 5]

>>> [1] # 5
[1 1 1 1 1]

>>> 1:5 # 1:5
[1 2 2 3 3 3 4 4 4 4 5 5 5 5 5]

>>> [0 1 2 3 4 5] # [0 1 2 3 4 5]
[1 2 2 3 3 3 4 4 4 4 5 5 5 5 5]
```

Eight copies of each of sixteen random numbers:

~~~spl svg=A
let r = Sfc32(671834);
let x = r.randomReal([-1 1], [16]);
(x # 8).stepPlot
~~~

![](Help/Image/numberSign-A.svg)

The name of this operator is `numberSign`.

* * *

See also: !, replicate, size

Guides: Binary Operators, List Functions

Unicode:
U+0023 # Number Sign,
U+2116 № Numero Sign,
U+2114 ℔ L B Bar Symbol
