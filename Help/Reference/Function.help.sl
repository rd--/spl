# Function

`Function` is the behaviour type.
Functions have fixed arity and must be applied to the correct number of arguments.

```
>>> let f = { true };
>>> f()
true

>>> {
>>> 	let f = { true };
>>> 	f(true)
>>> }.hasError
true

>>> let f = { :x | x * x };
>>> f(9)
81

>>> let f/1 = square/1;
>>> f(9)
81
```

The predicate is `isFunction`:

```
>>> { }.isFunction
true
```

The arity is given by `argumentCount`:

```
>>> { }.argumentCount
0L

>>> { :x | x * x }.argumentCount
1L
```

The empty function answers `nil`:

```
>>> let f = { };
>>> f()
nil
```

Unlike method,
the names of function arguments cannot be retrieved using `parameterNames`:

```
>>> { :x :y |
>>> 	(x * x) + (y * y)
>>> }.parameterNames
nil
```

Functions can be tested for identity but not equality:

```
>>> let a = { :x | x * x };
>>> let b = { :x | x * x };
>>> (a/1 == b/1, { a/1 = b/1 }.hasError)
(false, true)
```

A function that returns a function that multiplies its argument by _n_:

```
>>> let f = { :n | { :x | x * n } };
>>> let g/1 = f(2);
>>> g(5)
10
```

_Rationale_:
The name _function_ is used in Sᴘʟ in preference to _procedure_ or _block_.
The name _block_ is from Smalltalk,
and is often used to refer to no-argument functions,
particularly in the context of implementing control structures.
Because conditional branches are implemented as blocks,
there is no _function return_ construct.
Because methods are simply functions there is no _method return_ construct.
Instead there is the delimited control method `withReturn`.

* * *

See also: apply, argumentCount, isFunction, withReturn

Guides: Apply Syntax, Function Functions, Function Semantics, Function Syntax, Method Syntax

References:
_Mathematica_
[1](https://reference.wolfram.com/language/ref/Function.html),
_Smalltalk_
5.4.3,
_W_
[1](https://en.wikipedia.org/wiki/Function_(computer_programming))

Unicode: U+03BB λ Greek Small Letter Lamda

Categories: Behaviour, Type
