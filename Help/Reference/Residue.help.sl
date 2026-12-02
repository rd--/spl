# Residue

- _Residue(m, n)_
- _mZn_

A `Residue` is a `Type` holding an `Integer` and a constant modulus.

```
>>> Residue(5L, 12L)
5Z12
```

Rewrite rule:

```
>> '7Z12'.splSimplify
Residue(7L, 12L)
```

Threads over lists:

```
>>> Residue([1L 3L 5L], [9L 12L 15L])
[1Z9 3Z12 5Z15]

>>> Residue([1L 3L 5L], 12L)
[1Z12 3Z12 5Z12]

>>> Residue(3L, [9L 12L 15L])
[3Z9 3Z12 3Z15]
```

There is a literal syntax for residues, _mZn_:

```
>>> 3Z5
Residue(3L, 5L)
```

`commonResidue` and `modulus` answer the components of a `Residue`:

```
>>> let x = 3Z5;
>>> (x.commonResidue, x.modulus)
(3, 5)
```

The unary form maps over appropriately shaped arrays:

```
>>> Residue[3 5]
3Z5

>>> Residue[3 5; 7 12]
[3Z5 7Z12]

>>> Residue[3 5; 7 12:; 4 5; 3 12]
[3Z5 7Z12; 4Z5 3Z12]
```

The literal syntax allows non-common residue values at the left:

```
>>> 10Z4
2Z4

>>> -1Z4
3Z4
```

Residues support basic arithmetic, `+`, `-`, and `*`:

```
>>> 9Z12 + 5Z12
2Z12

>>> 9 + 5 % 12
2

>>> 2Z12 - 5Z12
9Z12

>>> 2 - 5 % 12
9

>>> 10Z7 * 11Z7
5Z7

>>> 10 * 11 % 7
5
```

`inverse` is the `modularInverse`:

```
>>> 3Z7.inverse
5Z7

>>> 1 - 3 % 7
5

>>> 3Z7 * 5Z7
1Z7

>>> 3 * 5 % 7
1
```

`/` is implemented in terms of `inverse`:

```
>>> 4Z7 / 3Z7
6Z7

>>> 4Z7 * 3Z7.inverse
6Z7

>>> 4 * 3.modularInverse(7) % 7
6

>>> 2Z7 / 5Z7
6Z7

>>> 5Z7 * 6Z7
2Z7
```

Only `isCoprime` values have an inverse:

```
>>> 6.isCoprime(15)
false

>>> {
>>> 	6Z15.inverse
>>> }.hasError
true
```

The operand may be an integer:

```
>>> 9Z12 + 5
2Z12

>>> 10Z7 * 11
5Z7
```

The operand may be negative:

```
>>> -10Z7 * 11
2Z7

>>> 11Z7 * -10
2Z7
```

A `Residue` may be the operand of an `Integer`:

```
>>> 5 + 9Z12
2Z12

>>> 10 * 11Z7
5Z7
```

or a collection:

```
>>> 9Z12 + [2 5]
[11Z12 2Z12]

>>> 9L + [2L 5L] % 12L
[11 2]

>>> [2 5] + 9Z12
[11Z12 2Z12]

>>> [2 5] + 9 % 12
[11 2]
```

It is an error if the two modulus are not equal:

```
>>> {
>>> 	9Z12 + 5Z7
>>> }.hasError
true
```

* * *

See also: ResidueSet, %, commonResidue, mod, modularInverse

Guides: Modular Arithmetic Functions

References:
_Mathematica_
[1](https://mathworld.wolfram.com/Congruence.html)
[2](https://mathworld.wolfram.com/Residue.html)
[3](https://mathworld.wolfram.com/CommonResidue.html)
