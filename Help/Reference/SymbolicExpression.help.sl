# SymbolicExpression

- _SymbolicExpression(operator, operands)_

A `Type` representing a symbolic expression.
The `printString` of a symbolic expression is an _S-expression_.

`SymbolicExpression` implements `=` and `~` symbolically:

```
>>> (`x` = `y`)
>>> .isSymbolicExpression
true

>> (`x` = `y`)
(= x y)
```

The type of a symbolic expression:

```
>>> (`x` + `y`).typeName
'SymbolicExpression'
```

`operator` answers the operator of the expression.
The `operator` is retained as the `unqualifiedName` of the `Function`:

```
>>> (`x` = `y`)
>>> .operator
>>> .isSymbol
true

>>> (`x` = `y`)
>>> .operator
>>> .name
'isEqual'

>>> min(`x`, `y`)
>>> .operator
>>> .name
'min'
```

Symbolic predicates:

```
>> `x` = `y`
(= x y)

>> `x` ~ `y`
(~ x y)

>> `x` / 2 ~ 0
(~ (/ x 2) 0)

>> 3 / `x`
(/ 3 x)
```

`isEqualSymbolicExpression` tests if two `SymbolicExpression` values are the same:

```
>>> let a = `x` + 3.141;
>>> let b = `y` * 1.618;
>>> { :i :j |
>>> 	i.isEqualSymbolicExpression(j)
>>> }.table([a, b], [a, b])
[true false; false true]
```

Symbolic expressions implement `adaptToNumberAndApply`:

```
>> `x` + 23
(+ x 23)

>> 3.141 / `x`
(/ 3.141 x)

>> (`x` ^ 2) + (`x` ^ 3)
(+ (^ x 2) (^ x 3))
```

Symbolic primitives thread over lists:

```
>> (`x` * [2 3] + [4 5])
[(+ (* x 2) 4), (+ (* x 3) 5)]
```

When printing symbolic expressions,
certain constant numbers are recognised as symbolic expressions:

```
>> `x` * 2.pi
(* x (* 2 π))
```

Symbolic expressions implement `Number`.
`square` multiplies a number by itself:

```
>> (23 - `x`).square
(* (- 23 x) (- 23 x))
```

`hypotenuse` is the `sqrt` of the sum of the squares:

```
>> `x`.hypotenuse(`y`)
(sqrt (+ (* x x) (* y y)))
```

The operator need not be a `Symbol`,
is may also be a `SymbolicExpression`:

```
>> SymbolicExpression(
>> 	SymbolicExpression(
>> 		'f',
>> 		[`x`]
>> 	),
>> 	[`y`]
>> )
((f x) y)
```

Evaluate `inner` using symbolic primitives:

```
>>> let f = '*'.symbolicBinaryPrimitive;
>>> let g = '+'.symbolicBinaryPrimitive;
>>> [
>>> 	f.inner([1 2], [3 4], g),
>>> 	f.inner([1 2; 3 4], [8 9], g),
>>> 	f.inner([9 8], [1 2; 3 4], g),
>>> 	f.inner([1 2; 3 4], [6 7; 8 9], g)
>>> ].deepCollect(printString/1)
[
	'(+ (* 1 3) (* 2 4))',
	 [
		 '(+ (* 1 8) (* 2 9))',
		 '(+ (* 3 8) (* 4 9))'
	 ],
	 [
		 '(+ (* 9 1) (* 8 3))',
		 '(+ (* 9 2) (* 8 4))'
	 ],
	 [
		 [
			 '(+ (* 1 6) (* 2 8))',
			 '(+ (* 1 7) (* 2 9))'
		 ],
		 [
			 '(+ (* 3 6) (* 4 8))',
			 '(+ (* 3 7) (* 4 9))'
		 ]
	 ]
]
```

`SymbolicExpression` implements `Do`,
`items` answers the expression and each of its parts in a left-biased pre-order traversal:

```
>> (`x` * `y` + `z`).items
[(+ (* x y) z), +, (* x y), *, x, y, z]
```

List common subexpressions:

```
>> let a = `x` * `x`;
>> (a * a).commonSubexpressions(==)
[(* x x)]
```

Simplify constant math operations:

```
>> `x` + 0
x

>> 0 + `x`
x

>> `x` - 0
x

>> `x` * 1
x

>> 1 * `x`
x

>> `x` / 1
x
```

Apply the function _f_ to symbols with names specified in the list _x_.
At one argument `Function`:

```
>> { :x |
>> 	x / 3 ^ 2
>> }.SymbolicExpression(['x'])
(^ (/ x 3) 2)
```

At two argument `Function`,
with unicode symbols:

```
>> { :x :y |
>> 	(2 * x) + (3 * y)
>> }.SymbolicExpression(['α' 'β'])
(+ (* 2 α) (* 3 β))
```

If the symbol names are elided the letters of the greek alphabet are used:

```
>> hypotenuse/2
>> .SymbolicExpression
(sqrt (+ (* α α) (* β β)))
```

A function that is `one` if either _x_ or _y_ are close to `zero`:

```
>> { :x :y |
>> 	(
>> 		(x ~ 0) | {
>> 			y ~ 0
>> 		}
>> 	).if {
>> 		1
>> 	} {
>> 		0
>> 	}
>> }.SymbolicExpression
(if (or (~ α 0) (~ β 0)) 1 0)
```

Plot the `Graph` of the `Tree` of a `SymbolicExpression`:

~~~spl svg=A
`x`.hypotenuse(`y`)
.Tree
.treePlot
~~~

![](Help/Image/SymbolicExpression-A.svg)

* * *

See also: Function, Symbol, commonSubexpressions, isEqualSymbolicExpression, name, printString, recogniseSymbolicExpression

Guides: Symbolic Functions
