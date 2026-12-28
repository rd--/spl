# operatorName

- _operatorName(x)_

Given a function name _x_ answer the standard operator form,
if there is one,
else answer _x_.

At `String`:

```
>>> 'plus'.operatorName
'+'
```

At `Symbol`:

```
>>> `isGreater`.operatorName
'>'
```

At `Function`,
defined in terms of `splOperatorNameToken`,
not `splOperatorSymbolToken`:

```
>>> +
>>> .operatorName
'+'

>>> plusSign/2
>>> .operatorName
'+'

>>> plusSign/2
>>> .unqualifiedName
>>> .splOperatorNameToken
'+'

>>> plus/2
>>> .unqualifiedName
>>> .splOperatorSymbolToken
'+'
```

Only the most universal operator forms are given:

```
>>> 'concatenation'.operatorName
'concatenation'
```

* * *

See also: splOperatorNameToken, splOperatorSymbolToken, splOperatorSymbolTable

Guides: Reflection Functions
