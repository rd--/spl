# isOne

- _isOne(x)_

Answer `true` if the number _x_ is `one`.

At `Float`:

```
>>> (1.0.isOne, 1.0 = 1.0)
(true, true)

>>> (0.0.isOne, 0.0 = 1.0)
(false, false)

>>> (1.0.pi.isOne, 1.0.pi = 1.0)
(false, false)
```

At `Integer`:

```
>>> 1L.isOne
true

>>> -1L.isOne
false
```

The literal notation _1.0_ is one:

```
>>> (1.0.isOne, 1.0 = 1.0)
(true, true)
```

At `Complex`:

```
>>> (1J0.isOne, 1J0 = 1.0)
(true, true)
```

At `Decimal`:

```
>>> let x = 1D;
>>> (x.isOne, x = x.one, x = 1)
(true, true, true)
```

* * *

See also: isEven, isNegative, isOdd, isPositive, isZero, one

Guides: Integer Functions

Categories: Testing, Math
