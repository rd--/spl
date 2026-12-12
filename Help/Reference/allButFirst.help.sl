# allButFirst

- _allButFirst([x₁ x₂ …], n=1)_

Answer a copy of the sequence _x_ containing all but the first _n_ elements.
Alias for `dropFirst`.
Signal an error if there are not enough elements.

At `List`:

```
>>> [1 .. 9].allButFirst(5)
[6 .. 9]
```

Compare to `drop`:

```
>>> [1 .. 9].drop(5)
[6 .. 9]
```

At `String`:

```
>>> 'Lermontov'.allButFirst(4)
'ontov'

>>> '123456'.allButFirst(6)
''
```

The unary form answers all but the first element:

```
>>> [1 .. 9].allButFirst
[2 .. 9]

>>> 'text'.allButFirst
'ext'
```

If the sequence has as many places as are discarded answer the empty sequence:

```
>>> [1].allButFirst
[]

>>> 1:1.allButFirst
1:0
```

If there are too few items an `error` is signalled:

```
>>> {
>>> 	[].allButFirst
>>> }.hasError
true

>>> [].drop(1)
[]
```

At `Range`:

```
>>> 1L:9L.allButFirst
2L:9L
```

* * *

See also: allButLast, drop

Guides: List Functions

References:
_Mathematica_
[1](https://reference.wolfram.com/language/ref/Rest.html)

Categories: Accessing
