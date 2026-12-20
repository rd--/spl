# Fraction Syntax

- _n/d_
- _nRd_
- _i.fR_

A `Fraction` is a number consisting of two integers,
a numerator and a denominator.

Rewrite rules:

```
>> '3/4'.splSimplify
Fraction(3L, 4L)

>> '3R4'.splSimplify
Fraction(3L, 4L)

>> '3.4R'.splSimplify
Fraction(34L, 10L)
```

Fractions may be written using the syntax _n/d_,
i.e. `3/4` or `2/3`:

```
>>> 3/4
Fraction(3, 4)

>>> 2/3
Fraction(2, 3)
```

Fraction literals allow underscores to be used as separators:

```
>> '123_456/456_789'.splSimplify
Fraction(123_456L, 456_789L)

>> '123_456R456_789'.splSimplify
Fraction(123_456L, 456_789L)

>>> 123_456/456_789
123456/456789
```

Fractions are automatically reduced:

```
>>> 6/4
3/2

>>> 6R4
3R2
```

Decimal fractions may be written _i.fR_,
where _i_ is the integer part and _f_ the fractional part:

```
>>> 3.4R
17/5

>>> 707.22R
35361/50

>>> 3.141R
3141/1000

>>> 23.0R
23/1
```

Sᴘʟ does not require binary operators to be white space separated,
and it is therefore possible to combine `Fraction Syntax` and the `/` binary operator:

```
>>> (7/6/5, 7/6 / 5, 7 / 6/5)
(7/30, 7/30, 35/6)
```

Fraction syntax assume that infix operators are written using white-space separators,
however at present the parser does not require this.
The expression _x/y/z_ should be an error,
however it is currently parsed as _x/y / z_.

```
>>> 3/4 / 5
3/20

>>> 3 / 4/5
15/4
```

Fraction syntax requires that _n_ and _d_ be integer literals.
The Sᴘʟ parser allows binary operators to be written without delimiting whitespace:

```
>> 'n/d'.splSimplify
solidus(n, d)
```

The infix dot of `Method Syntax` has precedence over infix binary operators.
By convention infix dots are written without delimiting white space,
except in the case of a preceding line break,
while binary operators are written with delimiting white space.
`Fraction` literals are parsed as a single token:

```
>>> 2/3.square
4/9

>>> 2 / 3.square
2/9

>>> (2 / 3).square
4/9
```

If the `Fraction` package is not installed,
the `Float` package can implement `Fraction` as `/`.

* * *

See also: Fraction

Guides: Number Syntax, Syntax Guides
