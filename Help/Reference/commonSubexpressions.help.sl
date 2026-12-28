# commonSubexpressions

- _commonSubexpressions(e, f/2)_

Answer a list of the subexpressions of the symbolic expression _e_ that occur more than once,
according to the comparator _f_.

List subexpressions that are common,
according to `==`.
This recovers `let` bound variables:

```
>> let a = `x` * `x`;
>> (a * a).commonSubexpressions(==)
[(* x x)]
```

List subexpressions that are common,
according to `==` and `isEqualSymbolicExpression`:

```
>> let e = ((`x` * `x`) * (`x` * `x`));
>> let a = e.commonSubexpressions(==);
>> let b = e.commonSubexpressions(
>> 	isEqualSymbolicExpression/2
>> );
>> (a, b)
([], [(* x x)])
```

* * *

See also: SymbolicExpression, ==, isEqualSymbolicExpression

Guides: Symbolic Functions
