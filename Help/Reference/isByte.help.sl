# isByte

- _isByte(n)_

Answer `true` if the number _n_ is an integer in the closed interval _(0,255)_,
else `false`.

At `Float`:

```
>>> 5.0.isByte
true

>>> -1.0.isByte
false
```

At `Integer`:

```
>>> 23L.isByte
true

>>> 37891241578931L.isByte
false
```

Non-integers are not bytes:

```
>>> 3.141.isByte
false
```

It is an `error` if the value is not a number:

```
>>> { 'x'.isByte }.hasError
true
```

* * *

See also: Integer, isBit, isInteger

Guides: Predicate Functions
