# repeatForeverWithBreak

- _repeatForeverWithBreak(f/1)_

Evaluate the one-argument function _f_ repeatedly,
passing a no-argument break function to exit:

```
>>> let a = [];
>>> let r = Sfc32(367814);
>>> { :break/0 |
>>> 	let b = r.nextRandomFloat;
>>> 	a.add!(b);
>>> 	(b < 0.125).ifTrue {
>>> 		break()
>>> 	}
>>> }.repeatForeverWithBreak;
>>> a
[0.26380 0.17762 0.10300]
```

* * *

See also: Function, repeatForever, whileFalse, whileTrue, withReturn

Guides: Control Functions, Function Functions, Non-local Return

References:
_SuperCollider_
[1](https://doc.sccode.org/Classes/Function.html#-loop)
