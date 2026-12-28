# fromCharacterCode

- _fromCharacterCode([c₁ c₂ …], e)_

Answer a `String` consisting of the sequence of characters with codes in _c_,
using the specified character encoding _e_.

Ascii space character:

```
>>> [32L].fromCharacterCode('Ascii')
' '
```

A `String` consisting of the sequence of characters with codes 97, 98, and 99:

```
>>> [97L 98L 99L]
>>> .fromCharacterCode('Ascii')
'abc'
```

A `List` of `Strings`:

```
>>> [97L 98L 99L; 100L 101L 102L]
>>> .fromCharacterCode('Ascii')
['abc' 'def']
```

Non-Ascii characters,
Utf-16:

```
>>> [225L 226L 227L]
>>> .fromCharacterCode('Utf16')
'áâã'

>>> 227.fromCodePoint
'ã'
```

Utf-8:

```
>>> [97].fromCharacterCode('Utf8')
'a'

>>> [206 177].fromCharacterCode('Utf8')
'α'

>>> [226 132 181].fromCharacterCode('Utf8')
'ℵ'
```

The inverse is `toCharacterCode`:

```
>>> 'áâã'.toCharacterCode('Utf16')
[225 226 227]
```

* * *

See also: Character, toCharacterCode

Guides: String Functions

References:
_Mathematica_
[1](https://reference.wolfram.com/language/ref/FromCharacterCode.html)
