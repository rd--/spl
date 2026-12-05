# numeratorDenominator

- _numeratorDenominator(n/d)_

Answer a `List` of the numerator and denominator of the `Fraction` _n/d_.

```
>>> 1/3.numeratorDenominator
[1L 3L]
```

Aliased to `components`:

```
>>> 1/3.components
[1L 3L]
```

At `Integer`:

```
>>> 3L.numeratorDenominator
[3L 1L]
```

Not implemented at `Float`:

```
>>> {
>>> 	3.0.numeratorDenominator
>>> }.hasError
true
```

* * *

See also: Fraction, List

Guides: Fraction Functions

References:
_J_
[1](https://code.jsoftware.com/wiki/Vocabulary/xco#dyadic),
