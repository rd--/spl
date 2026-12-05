# splParseExpression

- _splParseExpression(s)_

Answer a `SymbolicExpression` representing the parse tree of the Sᴘʟ expression at the string _s_.

A program expression is indicated by 𝒫,
an identifier by a `Symbol`:

```
>> 'x; y'
>> .splParseExpression
(𝒫 x y)
```

A list expression is indicated by 𝓛.
Reserved words and numeric literals are represented by their values:

```
>> '[false, nil, true, []]'
>> .splParseExpression
(𝒫 (𝓛 false nil true (𝓛)))

>> '[3.141 23.0 23L 23]'
>> .splParseExpression
(𝒫 (𝓛 3.141 23 23 23))
```

Application is indicated ordinarily:

```
>> 'f(x)'
>> .splParseExpression
(𝒫 (f x))

>> 'f(x, y)'
>> .splParseExpression
(𝒫 (f x y))
```

Infix application is written in prefix form:

```
>> 'x + y'
>> .splParseExpression
(𝒫 (plusSign x y))

>> 'x + (y * z)'
>> .splParseExpression
(𝒫 (plusSign x (asterisk y z)))
```

`Fraction`, `Complex` and `Residue` are written as applications:

```
>> '[2/3 2.0J3.0]'
>> .splParseExpression
(𝒫 (𝓛 (Fraction 2 3) (Complex 2 3)))
```

Let binding is indicated by ≔.
Assignment is indicated by ←:

```
>> 'let x = nil; x := 1; x'
>> .splParseExpression
(𝒫 (≔ x nil) (← x 1) x)
```

Functions are indicated by 𝜆.
Function arguments, if present, are indicated by 𝓐 at the first operand:

```
>> '{ :x | { x } }'
>> .splParseExpression
(𝒫 (𝜆 (𝓐 x) (𝜆 x)))
```

Let bindings, if present, follow arguments:

```
>> '{ :x | let y = x; y }'
>> .splParseExpression
(𝒫 (𝜆 (𝓐 x) (≔ y x) y))
```

Conditionals are ordinary functions,
branches are manually delayed:

```
>> 'x.if { 1 } { 0 }'
>> .splParseExpression
(𝒫 (if x (𝜆 1) (𝜆 0)))
```

The `hypotenuse` function:

```
>> '{ :x :y | ((x * x) + (y * y)).sqrt }'
>> .splParseExpression
(𝒫 (𝜆 (𝓐 x y)
 (sqrt (plusSign (asterisk x x) (asterisk y y))))
)
```

* * *

See also: SymbolicExpression, splParseTree

Guides: Reflection Function
