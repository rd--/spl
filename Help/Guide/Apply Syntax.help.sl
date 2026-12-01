# Apply Syntax

- _f()_
- _f(x)_
- _f(x, y…)_

Ordinarily function and method application is written _f(x, …)_,
where _f_ is the _unqualified name_ of the function or method,
and _x…_ are the arguments.

Apply syntax is not rewritten by the simplifier:

```
>> 'f()'.splSimplify
f()

>> 'f(x)'.splSimplify
f(x)

>> 'f(x, y)'.splSimplify
f(x, y)
```

Apply method directly:

```
>>> min(3, 4)
3
```

Higher order methods:

```
>>> [3 4].reduce(min/2)
3
```

Operators are especially named methods whose arity,
when written _free_,
is known to be two:

```
>>> 3 + 4
7

>>> 1:9.reduce(+)
45

>>> +
plusSign/2
```

Operators can also be written in prefix form and `Method Syntax` forms:

```
>>> +(3, 4)
7

>>> 3.+(4)
7
```

No argument method application is written _f()_.

```
>>> let f = { 7 };
>>> f()
7

>>> let x = 1;
>>> let f = { x := x + 1 };
>>> 6.timesRepeat(f/0);
>>> x
7
```

Bindings to functions with the same name,
in the same scope,
with different arities,
introduce distinct bindings:

```
>>> let f = { 1 };
>>> let f = { :x | x + 1 };
>>> (f(), f(1))
(1, 2)
```

* * *

See also: Function, Method, comma, leftParenthesis, rightParenthesis

Guides: Method Syntax, Syntax Guides

Categories: Syntax
