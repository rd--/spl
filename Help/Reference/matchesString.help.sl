# matchesString

- _matchesString(r, s)_

Answers `true` if the string _s_ exactly matches the regular expression _r_,
else `false`.

With _*_:

```
>>> RegularExpression('ab*c')
>>> .matchesString('abc')
true

>>> RegularExpression('ab*c')
>>> .matchesString('-abc-')
false
```

With _|_ and _+_:

```
>>> RegularExpression('c(a|d)+r')
>>> .matchesString('caddar')
true

>>> RegularExpression('c(a|d)+r')
>>> .matchesString('-caddar-')
false
```

* * *

See also: RegularExpression, match, matchesRegularExpression, search

Guides: Predicate Functions, Regular Expression Functions
