# colonEqualsSign

- _x := y_

`:=` is a syntax token, it is not an operator.

`:=` separates the variable name and the expression in `Assignment Syntax`.

```
>>> let x = nil;
>>> x := 3;
>>> x * x
9
```

The value of an assignment expression is the value being assigned:

```
>>> let x = 0;
>>> (x, 3 + (x := 4), x)
(0, 7, 4)
```

Assigning to multiple variables:

```
>>> let x = nil;
>>> let y = nil;
>>> x := y := 1;
>>> (x, y)
(1, 1)
```

It is an error to assign to an undeclared variable:

```
>>> {
>>> 	x := 3
>>> }.hasError
true
```

The `:=` symbol is also part of `Put Syntax`, `List Assignment Syntax` and `Property Write Syntax`.

The name of this token is `colonEqualsSign`.

Where supported `:=` is displayed either as ← or ≔.

* * *

See also: :, =

Guides: Assignment Syntax, List Assignment Syntax, Property Write Syntax, Put Syntax, Syntax Tokens

References:
_Apl_
[1](https://aplwiki.com/wiki/Assignment),
_J_
[1](https://code.jsoftware.com/wiki/Vocabulary/eqco)

Unicode:
U+2190 ← Leftwards Arrow,
U+2254 ≔ Colon Equals,
U+2A74 ⩴ Double Colon Equal

Categories: Assignment, Syntax
