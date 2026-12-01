# $> (dollarSignGreaterThanSign)

- _x $> f/1_

Sometimes defined as the operator form of `in` and `with`.
Apply the unary function _f_ to the object _x_.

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

Guides: Apply Syntax, Binary Operators, Function Functions
