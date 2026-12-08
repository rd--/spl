# base64Encode

- _base64Encode(b)_

Answer the byte array _b_ encoded as a Base-64 `String`.
The inverse is `base64Decode`.

Encode Ascii text:

```
>>> 'Hello World'
>>> .asciiByteArray
>>> .base64Encode
'SGVsbG8gV29ybGQ='
```

Encode Unicode text:

```
>>> '◻◼'
>>> .utf8ByteArray
>>> .base64Encode
'4pe74pe8'
```

Encode bytes:

```
>>> ByteArray[1 .. 20]
>>> .base64Encode
'AQIDBAUGBwgJCgsMDQ4PEBESExQ='
```

Encode Json:

```
>>> '{1, 2, 3, 4, 5}'
>>> .asciiByteArray
>>> .base64Encode
'ezEsIDIsIDMsIDQsIDV9'
```

* * *

See also: base16Encode, base64Decode

Guides: Parsing Functions

References:
_Mathematica_
[1](https://reference.wolfram.com/language/ref/BaseEncode.html),
_W_
[1](https://en.wikipedia.org/wiki/Base64)
