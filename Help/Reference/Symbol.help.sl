# Symbol

- _Symbol(x)_
- _`x`_

A `Type` representing a named symbol specified by the string _x_.

Rewrite rule:

```
>> '`x`'.splSimplify
Symbol('x')
```

Symbols have a predicate and a name:

```
>>> let x = 'x'.Symbol;
>>> (x.isSymbol, x.name)
(true, 'x')
```

There is a literal notation for symbols:

```
>>> `x`.isSymbol
true
```

Symbols implement the `Number` trait,
answering `SymbolicExpression` values:

```
>>> (`x` + 23).isSymbolicExpression
true
```

Symbols are cached on construction,
so that equal symbols compare identically:

```
>>> `x` == `x`
true
```

The cache is stored at the `System` `symbolDictionary`:

```
>>> system
>>> .symbolDictionary
>>> .at('x')
>>> .isSymbol
true
```

However `=` is defined symbolically:

```
>> `x` = `x`
(= x x)
```

The `storeString` of a `Symbol` uses the constructor notation:

```
>> `x`.storeString
Symbol('x')

>> `plus`.storeString
Symbol('plus')
```

The `printString` of a `Symbol` is its name:

```
>>> Symbol('x').printString
'x'

>>> `plus`.printString
'+'
```

* * *

See also: DoubleQuotedString, String, SymbolicExpression, name

Guides: String Syntax

Unicode: U+00060 Grave Accent

Categories: Logic, Type
