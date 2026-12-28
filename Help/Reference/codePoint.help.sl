# codePoint

- _codePoint(c)_

Answer the Unicode code point of the character _c_.

At `String`:

```
>>> ' '.codePoint
16b0020

>>> 'a'.codePoint
16b0061

>>> 'c'.codePoint
16b0063

>>> 'π'.codePoint
16b03C0

>>> '’'.codePoint
16b2019

>>> '€'.codePoint
16b20AC

>>> '∮'.codePoint
16b222E
```

It is an error if the string has more than one place:

```
>>> { 'xy'.codePoint }.hasError
true
```

At `Character`:

```
>>> Character(32).codePoint
16b0020

>>> Character'c'.codePoint
16b0063
```

The inverse is `fromCodePoint`:

```
>>> 8364.fromCodePoint
'€'

>>> 8750.fromCodePoint
'∮'
```

* * *

See also: Character, String, asciiValue, codePoints

Guides: String Functions

References:
_Python_
[1](https://docs.python.org/3/library/functions.html#ord),
_Smalltalk_
5.3.4.5,
_Tc39_
[1](https://tc39.es/ecma262/multipage/text-processing.html#sec-string.prototype.codepointat)
_Unicode_
[1](https://unicode.org/ucd/)

Categories: Accessing
