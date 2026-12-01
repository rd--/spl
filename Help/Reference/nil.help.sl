# nil

- _nil_

`nil` represents a prior value for variables that have not been initialized,
or for results which are meaningless.

```
>>> nil.isNil
true
```

`nil` can be copied,
and answers `nil`:

```
>>> nil.copy
nil
```

`nil` is identical to itself:

```
>>> let a = nil;
>>> let b = a.copy;
>>> a == b
true
```

`nil` is a reserved word, like `true` and `false`.

* * *

See also: Nil, Void, false, true

Guides: Literals Syntax, Nil Functions
