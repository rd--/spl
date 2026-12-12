# systemCommand

- _systemCommand(system, c, [a₁ a₂ …])_

Run the system command name _c_ with arguments _a_ synchronously.
Answer a `Record` of the result.
The result fields are _exitCode_, _outputText_ and _errorText_.

Test that a file exists:

~~~spl
>>> system
>>> .systemCommand(
>>> 	'test',
>>> 	[
>>> 		'-f',
>>> 		'/etc/passwd'
>>> 	]
>>> )
(exitCode: 0.0, outputText: '', errorText: '')
~~~

Count the words in a file:

~~~spl
>>> system
>>> .systemCommand(
>>> 	'wc',
>>> 	[
>>> 		'-w',
>>> 		'/etc/passwd'
>>> 	]
>>> ).at('outputText')
>>> .withoutTrailingBlanks
'62 /etc/passwd'
~~~

If the system command does not exist an `error` is signaled:

```
>>> {
>>> 	system.systemCommand(
>>> 		'/CommandDoesNotExist',
>>> 		[]
>>> 	)
>>> }.hasError
true
```

* * *

See also: environmentVariable

Guides: System Functions
