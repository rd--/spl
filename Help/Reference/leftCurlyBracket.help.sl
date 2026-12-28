# leftCurlyBracket

`{` is a balanced syntax token, closed by `}`.
It is not an operator.
`{` begins a function that is subsequently ended by `}`.

Unicode code-point:

```
>>> '{'.codePoint
16b7B
```

`Function Syntax`:

```
>>> { 3.141 }
>>> .isFunction
true
```

`Trailing Function Syntax`:

```
>>> 1:9.product { :x | x * 2 + 1 }
654_729_075
```

The name of this syntax token is `leftCurlyBracket`.

* * *

See also: leftParenthesis, leftSquareBracket, rightCurlyBracket

Guides: Function Syntax, Syntax Tokens, Trailing Function Syntax

Unicode: U+007B Left Curly Bracket
