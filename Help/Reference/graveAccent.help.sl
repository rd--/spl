# graveAccent

- \`…\`

Grave accent is a syntax token, it is not an operator.

Unicode code-point:

```
>>> '`'.codePoint
16b60
```

It is part of `String Syntax`,
where it is the quotation character for `Symbol` values.

```
>>> `x`.isSymbol
true
```

Symbols are cached,
and hence identical by construction:

```
>>> let a = `x`;
>>> let b = Symbol('x');
>>> a == b
true
```

The name of this syntax token is `graveAccent`.

* * *

See also: Symbol, apostrophe, quotationMark

Guides: String Syntax

Unicode: U+0060 ` Grave Accent
