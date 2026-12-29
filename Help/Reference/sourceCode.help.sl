# sourceCode

- _sourceCode(m)_

Answer the definition of the method _m_.

The definition of the method `square`,
which is defined at the trait `Number`:

```
>>> system.methodLookupAtSignature(
>>> 	'@Number>>square/1'
>>> ).sourceCode.splCondenseProgramText
'{ :self | self * self }'
```

* * *

See also: Method, System, Trait, Type

Guides: Reflection Functions
