# matchAll

- _matchAll(r, s)_

Answer a list of substrings of the string _s_ that match the regular expression _r_.

```
>>> RegularExpression('c(a|d)+r', 'g')
>>> .matchAll('car cdr cadr')
['car' 'cdr' 'cadr']

>>> RegularExpression('c(a|d)+r', 'g')
>>> .matchAll('does not')
[]

>>> RegularExpression('ab*c', 'g')
>>> .matchAll('ab abc ac')
['abc' 'ac']
```

* * *

See also: RegularExpression

Guides: Regular Expression Functions

References:
_Tc39_
[1](https://tc39.es/ecma262/multipage/text-processing.html#sec-string.prototype.matchall)
