# recogniseSymbolicExpression

- _recogniseSymbolicExpression(x)_

Answer a `SymbolicExpression` for the number _x_,
if it is recognised,
else answer _x_.

```
>>> [1.0.pi, 2.0.pi].collect { :each |
>>> 	each
>>> 	.recogniseSymbolicExpression
>>> 	.printString
>>> }
[
	'π'
	'(* 2 π)'
]
```

* * *

See also: SymbolicExpression
