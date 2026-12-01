# Method Syntax

- _x.f_
- _x.f(y, …)_

Apply the function _f_ to the arguments _x_, _y_ and so on.

Rewrite rules:

```
>> 'x.f'.splSimplify
f(x)

>> 'x.f(y)'.splSimplify
f(x,y)

>> 'x.f(y, z)'.splSimplify
f(x, y, z)
```

The unary case:

```
>>> 9.sqrt
sqrt(9)
```

The binary case:

```
>>> 3.min(4)
min(3, 4)
```

_Rationale_:
Method syntax can make writing from left to right simpler.
Extending _f(x)_ to _g(f(x), y)_ requires inserting characters to both the left and the right of the existing text.
Extending _f(x)_ to _f(x).g(y)_ requires inserting characters only at the right of the existing text.
Method syntax is particularly useful if the insertion cursor is already at the end of the existing text.

_Note:_
`Record Syntax` does not allow _()_ to be the empty dictionary,
_(:).f_ means _f((:))_.

* * *

See also: .

Guides: Apply Syntax, Record Syntax

Categories: Syntax
