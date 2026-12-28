# String

- _String(n, c)_

`String` is the `Type` of text literals and constants.

String literal syntax:

```
>>> 'string'.typeName
'String'

>>> 'string'.size
6
```

Construct constant string of _n_ places,
each being the character _c_:

```
>>> String(9, '.')
'.........'

>>> String(9, ' ')
'         '

>>> 9.emptyString
'         '
```

Strings do not implement the `Collection` or `Sequence` traits,
however they do implement `At`, `Do` and `Indices`.

There is a `Character` type,
however ordinarily characters are represented as single element string values.
Iterating over a string supplies each succesive character of the `String`,
and fetching an indexed location in a string answers a character:

```
>>> 'string'.at(1).typeName
'String'
```

Strings are not lists of characters.

Strings are immutable, i.e. there is no `put` implementation.

Strings are comparable:

```
>>> ('x' = 'y', 'x' != 'y')
(false, true)

>>> ('x' <| 'y', 'x' |> 'y')
(true, false)

>>> ('xy' <| 'x', 'xy' |> 'x')
(false, true)

>>> ('1' = 1, 1 = '1')
(false, false)

>>> ('1' != 1, 1 != '1')
(true, true)
```

List of traits implemented by `String`:

```
>>> system.typeLookup('String')
>>> .traitNameList
>>> .sort!
[
	'@At'
	'@Character'
	'@Compare'
	'@Copy'
	'@Do'
	'@Equal'
	'@Indices'
	'@Json'
	'@Object'
	'@Store'
]
```

_Implementation Note_:
Javascript has a curious implementation of Unicode.
String indexing only makes sense for strings that are in the _Basic Multilingual Plane_.

* * *

See also: AsciiString, Character, DoubleQuotedString, Symbol, asciiByteArray, characterList, utf16List, utf8ByteArray

Guides: String Functions, String Syntax

Unicode: U+00027 Apostrophe

References:
_Python_
[1](https://docs.python.org/3/builtins/stdtypes.html#str),
_Smalltalk_
5.7.13
