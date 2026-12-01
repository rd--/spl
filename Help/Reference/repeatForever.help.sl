# repeatForever

- _repeatForever(f/0)_

Evaluate the no-argument function _f_ repeatedly,
ending only if the function explicitly returns (non-locally):

```
>>> { :return/1 |
>>> 	{
>>> 		system
>>> 		.randomBoolean(0.5, [])
>>> 		.ifTrue {
>>> 			true.return
>>> 		}
>>> 	}.repeatForever
>>> }.withReturn
true
```

* * *

See also: Function, repeatForeverWithBreak, whileFalse, whileTrue

Guides: Control Functions, Function Functions, Non-local Return

References:
_SuperCollider_
[1](https://doc.sccode.org/Classes/Function.html#-loop)
