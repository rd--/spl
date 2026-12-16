# modulo

- _modulo(m, n, d=0)_

Alias for `mod`.
The operator form is `%`.

Compare `modulo` and `remainder`:

```
>>> (modulo(13, 4), remainder(13, 4))
(1, 1)

>>> (modulo(-13, 4), remainder(-13, 4))
(3, -1)

>>> (modulo(13, -4), remainder(13, -4))
(-3, 1)

>>> (modulo(-13, -4), remainder(-13, -4))
(-1, -1)
```

* * *

See also: Integer, %, mod

Guides: Division Functions
