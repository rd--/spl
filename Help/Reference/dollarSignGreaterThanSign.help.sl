# $> (dollarSignGreaterThanSign)

- _x $> f/1_

Apply the unary function _f_ to the object _x_.
This is the operator form of `in` and `with`.

```
>>> let $> = in/2;
>>> 3 $> { :x |
>>> 	x * x * x
>>> }
27

>>> let $> = in/2;
>>> 3 * 3 * 3 $> cubeRoot/1
3
```

The name of this operator is `dollarSignGreaterThanSign`.

* * *

See also: <$

Guides: Apply Syntax, Binary Operators, Function Functions, Value Apply Syntax
