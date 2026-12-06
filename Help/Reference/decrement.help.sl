# decrement

- _decrement(x)_

Answer _x_ minus `one`,
also called _predecessor_.

At `Float`:

```
>>> -5.0.decrement
-6.0

>>> 0.0.decrement
-1.0
```

At `Complex`:

```
>>> 4J2.decrement
3J2
```

Threads over lists:

```
>>> [-5 1 0 5].decrement
[-6 0 -1 4]
```

The inverse is `increment`:

```
>>> [1 .. 5].decrement.increment
[1 .. 5]
```

* * *

See also: Number, +, increment

References:
_J_
[1](https://code.jsoftware.com/wiki/Vocabulary/ltco)
