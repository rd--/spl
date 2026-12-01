# signal

- _signal(e)_

Signal the occurrence of an exceptional condition _e_.
Execution of the current `Function` will stop, the statements after `signal` will not be executed.
Control will be passed to the first `error` handler `Function` in the call stack.
If no such handler exists, the program will terminate.

```
>>> {
>>> 	Error('An error').signal
>>> }.ifError { :err |
>>> 	err.messageText
>>> }
'An error'
```

* * *

See also: Error, ensure, error, ifError

Guides: Control Functions, Error Functions

References:
_Mdn_
[1](https://developer.mozilla.org/en-US/docs/Web/JavaScript/Reference/Statements/throw),
_Smalltalk_
5.5.2.1,
_Tc39_
[1](https://tc39.es/ecma262/multipage/ecmascript-language-statements-and-declarations.html#sec-throw-statement)
