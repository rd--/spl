# - (hyphenMinus)

- _m - n_
- _n.-_

The binary form is `substract`.

```
>>> 10 - 3
subtract(10, 3)
```

The unary form is `negate`.

```
>>> 3.-
negate(3)
```

Unicode code-point:

```
>>> '-'.codePoint
16b2D
```

The name of this operator is `hyphenMinus`:

```
>>> 'm - n'.splSimplify
'hyphenMinus(m, n)'

>>> 'n.-'.splSimplify
'hyphenMinus(n)'
```

Where supported `-` is displayed as −.

* * *

See also: *, +, /, ^, negate, subtract

Guides: Binary Operators

Unicode:
U+002D - Hyphen-minus,
U+2010 ‐ Hyphen,
U+2212 − Minus Sign
