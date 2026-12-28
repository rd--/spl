# / (solidus)

- _m / n_
- _n./_

The binary form is `divide`.

```
>>> 77 / 11
divide(77, 11)
```

The unary form is `reciprocal`.

```
>>> 4./
reciprocal(4)

>>> [2 4 8]./
[0.5 0.25 0.125]

>>> 77 * 11./
77 / 11
```

Where supported `/` is displayed as ÷.

Unicode code-point:

```
>>> '/'.codePoint
16b2F
```

The name of this operator is `solidus`:

```
>>> 'm / n'.splSimplify
'solidus(m, n)'

>>> 'n./'.splSimplify
'solidus(n)'
```

This glyph forms part of the `Fraction Syntax`:

```
>>> 616/33
Fraction(56, 3)

>>> 616 / 33
18.666
````

Numerator of _1/4-1/n^2_,
from Balmer spectrum of hydrogen,
OEIS [A061037](https://oeis.org/A061037):

~~~spl svg=A oeis=A061037
(1/4 - (2L:125L ^ 2L)./)
.numerator
.scatterPlot
~~~

![](Help/Image/solidus-A.svg)

This glyph also forms part of the `Arity Syntax`,
where it separates the function name and the arity qualifier,
and `Comment Syntax`,
as part of the digraphs `solidusAsterisk` and `asteriskSolidus`.

* * *

See also: *, +, -, //, divide, reciprocal

Guides: Arithmetic Functions, Arity Syntax, Binary Operators, Comment Syntax, Fraction Syntax, Mathematical Functions

Unicode:
U+0002F / Solidus,
U+00B0 ⧸ Big Solidus,
U+00F7 ÷ Division Sign,
U+2044 ⁄ Fraction Slash

Categories: Math, Operator
