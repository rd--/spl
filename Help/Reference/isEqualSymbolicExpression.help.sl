# isEqualSymbolicExpression

- _isEqualSymbolicExpression(x, y)_

`=` at `SymbolicExpression` answers a `SymbolicExpression`, not a `Boolean`.
`isEqualSymbolicExpression` answers a `Boolean`.

At `Symbol`:

```
>>> `x`.isEqualSymbolicExpression(`x`)
true

>>> `*`.isEqualSymbolicExpression(`+`)
false

>>> `*`.isEqualSymbolicExpression(3.141)
false

>>> let a = `x`;
>>> let b = `x` + 1.0;
>>> isEqualSymbolicExpression(a, b)
false
```

At `Float`:

```
>>> 3.141.isEqualSymbolicExpression(`x`)
false
```

At `SymbolicExpression`:

```
>>> (`x` + 1.0)
>>> .isEqualSymbolicExpression(`x`)
false

>>> (`x` * `x`)
>>> .isEqualSymbolicExpression(`x` + `x`)
false

>>> (`x` * `x`)
>>> .isEqualSymbolicExpression(`x` * `x`)
true

>>> (`x` + 1.0)
>>> .isEqualSymbolicExpression(`x` + `y`)
false
```

* * *

See also: Float, Symbol, SymbolicExpression, =, ==

Guides: Symbolic Functions
