# isSeparator

- _isSeparator(c)_

Answer `true` if the character _c_ is one of the separator characters,
which are space, carriage return, tab, line feed, or form feed.

```
>>> ' '.isSeparator & {
>>> 	' '.isSpace
>>> }
true

>>> '\t'.isSeparator & {
>>> 	'\t'.isTab
>>> }
true

>>> '\n'.isSeparator & {
>>> 	'\n'.isLineFeed
>>> }
true

>>> '\r'.isSeparator & {
>>> 	'\r'.isCarriageReturn
>>> }
true

>>> '\f'.isSeparator & {
>>> 	'\f'.isFormFeed
>>> }
true
```

* * *

See also: Character, isBlank, isCarriageReturn, isFormFeed, isLineFeed, isSpace, isTab

Guides: Predicate Functions, String Functions

Unicode:
U+0009 Character Tabulation,
U+000A Line Feed,
U+000B Line Tabulation,
U+000C Form Feed,
U+000D Carriage Return,
U+0020 Space
