# evaluate

- _evaluate(system, s)_

Compile and execute the program at the string _s_ in the context of `system`.

Add two integers:

```
>>> system.evaluate('3L + 4L')
7L
```

A float raised to a float:

```
>>> system.evaluate('1.0.pi ^ 1.0.e')
22.45915
```

* * *

See also: System, evaluateNotifying

Guides: Reflection Functions

References:
_Python_
[1](https://docs.python.org/3/builtins/functions.html#eval),
_Tc39_
[1](https://tc39.es/ecma262/multipage/global-object.html#sec-eval-x)
