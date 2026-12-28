# ~ (tilde)

- _p ~ q_

The operator form of `isSimilar`.

```
>>> 1.e ~ 2.7183
isSimilar(1.e, 2.7183)
```

The name of this operator is `tilde`.

Unicode code-point:

```
>>> '~'.codePoint
16b007E
```

Where supported `~` is displayed as ≈:

```
>>> '≈'.codePoint
16b2248
```

_Rationale_:
Writing _~_ to indicate _similar to_ is a standard mathematical notation,
as is writing _≈_ to indicate _approximately_.
In Smalltalk `~=` is the operator for _not equal to_,
and `~~` is the operator for _not identical to_.
In Sᴘʟ these operators are written `!=` and `!==`,
in order to allow writing `!~` as _not similar to_.

* * *

See also: !=, !~, <~, =, >~, isDissimilar, isSimilar

Guides: Comparison Functions

Unicode:
U+007E ~ Tilde,
U+2248 ≈ Almost Equal To
