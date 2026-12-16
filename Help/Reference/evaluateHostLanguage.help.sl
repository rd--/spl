# evaluateHostLanguage

- _evaluateHostLanguage(system, s)_

Compile and execute the host-language program at the string _s_ in the context of `system`.

Calculate the absolute value of a number:

```
>>> system.evaluateHostLanguage(
>>> 	'Math.abs(-23.0)'
>>> )
23.0
```

When the interpreter is run with the tracing `typeName` function,
the trace can be read as:

~~~spl stochastic
system.evaluateHostLanguage(
	'typeNameTrace'
).associationsSwapped.reverseSort
~~~

* * *

See also: evaluate

Guides: Reflection Functions
