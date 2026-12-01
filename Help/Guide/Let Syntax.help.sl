# Let Syntax

- _let v = e;_

Let syntax declares a temporary variable _v_ to have the value of the expression _e_.

```
>>> let n = 1;
>>> n + n
2
```

Let syntax allows temporaries to be initialised when declared.
Note that only one binding is allowed per `let` statement.

The sequence of initiliasers is retained, subsequent initialisations may refer to the value of previous initialisations.

```
>>> let i = 3;
>>> let j = i + 4;
>>> j
7
```

Let bindings may be interspersed with other statements:

```
>>> let i = 3;
>>> i := i * i;
>>> let j = i + 1;
>>> (i, j)
(9, 10)
```

Write a statement within a `let` binding sequence:

```
>>> let x = 3;
>>> 5.timesRepeat { x := x * x };
>>> let y = x - 1;
>>> (x, y)
(1853020188851841, 1853020188851840)
```


Initialising a value to a `Function` literal rewrites the bound name to its arity qualified form,
unless it is already arity qualified:

```
>> 'let f = { :x | x }; f/1'.splSimplify
let f/1 = { :x | x }; f/1

>> 'let f/1 = { :x | x }; f/1'.splSimplify
let f/1 = { :x | x }; f/1

>>> let f = { :x | x * 2 + 1 };
>>> (
>>> 	f(11),
>>> 	{ f.unaryApply(11) }.hasError
>>> )
(23, true)
```

It is allowed to `let` bind a binary operator,
if the binding is to an expression,
or an _n_-ary operator,
if the binding is to a function literal:

```
>>> let ^ = power/2;
>>> 3.0 ^ 7.0
2187.0

>>> let ^ = { :x :y |
>>> 	power(x, y)
>>> };
>>> 3.0 ^ 7.0
2187.0

>>> let ^ = { :x |
>>> 	power(x, x)
>>> };
>>> 7.0.^
823543.0
```

The syntax token `_` may be used to indicate a binding to an unused name.

The syntax requires that all temporaries have initialisers, there is no implicit `nil` initialiser.

Note that the initialiser syntax, _p = x_, is distinct from the assignment syntax, _p := x_.

```
>>> let n = 3 + 4;
>>> n
7

>>> var n;
>>> n := 3 + 4;
>>> n
7
```

There are additional rules to destructure `Sequence` and `Dictionary` values,
see `List Assignment Syntax` and `Record Assignment Syntax`.

At `List`:

```
>>> let [i, j, k] = [1, 2, 3];
>>> i + j * k
9
```

At `Record`:

```
>>> let (i: i, j: j, k: k) = (i: 1, j: 2, k: 3);
>>> i + j * k
9
```

The notation _let (x: x, y: y) = p;_ initialises the variables _x_ and _y_ to the values _p['x']_ and _p['y']_.

The key name and variable name do not need to be equal, although that is the common case.

This rule can make writing temporaries with long initializers spanning multiple lines clearer.

_Rationale_:
Initialising temporary variables as they are declared makes it clear in which cases they are used simply as names (assigned to using the `=` notation) and in which cases they are used as mutable state (assigned to using `:=`).

_Subtleties_:
The list and dictionary initialisers must only evaluate the right hand side once.
A gensym-ed private name is used to store the initial value, and that name is used for the destructuring.

This syntax can make programs that declare many variables, or that comment on variables between each declaration, clearer to read.
The program below is by James McCartney and is taken from the SuperCollider2 documentation.

~~~spl syn=A
/* Ten voices of a random sine percussion sound */
let s = {
	resonz(
		dust(0.2) * 50.0,
		rand(200.0, 3200.0),
		0.003
	)
} !+ 10;
/* Reverb predelay time */
let z = delayC(s, 0.048, 0.048);
/* Seven parallel length modulated comb delays */
let y = {
	combL(
		z,
		0.1,
		lfNoise1(rand(0.0, 0.1)) * 0.04 + 0.05,
		15.0
	)
} !+ 7;
/* Two parallel chains of four allpass delays */
4.timesRepeat {
	y := allpassC(
		y,
		0.050,
		[rand(0.0, 0.050), rand(0.0, 0.050)],
		1
	)
};
/* Add original sound to reverb */
s + (0.2 * y)
~~~

Let syntax is not rewritten by the simplifier:

```
>>> 'let y = f(x); y'.splSimplify
'let y = f(x); y'
```

* * *

See also: =, _, let

Guides: List Assignment Syntax, Syntax Guides, Temporary Function Syntax
