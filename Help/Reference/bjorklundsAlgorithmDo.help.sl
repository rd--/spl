# bjorklundsAlgorithmDo

- _bjorklundsAlgorithmDo(k, n, f/1)_

Apply the function _f_ at each step of Bjorklund’s algorithm.
The algorithm mutates the same `List` at each step,
to retain use `deepCopy` or `flatten`.
Answers the final result sequence.

```
>>> let l = [];
>>> let r = 3.bjorklundsAlgorithmDo(8) { :each |
>>> 	l.add!(each.flatten)
>>> };
>>> (l, r)
(
	[
		1 1 1 0 0 0 0 0;
		1 0 1 0 1 0 0 0;
		1 0 0 1 0 0 1 0
	],
	[1 0 0 1 0 0 1 0]
)
```

* * *

See also: bjorklundsAlgorithm, euclideanAlgorithm

Guides: Mathematical Functions, Scale Functions
