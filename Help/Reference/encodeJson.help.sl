# encodeJson

- _encodeJson(x)_

Encode the object _x_ as a _Json_ value.
The encoding is defined by _ECMA-404: The JSON Data Interchange Standard_.
Answers a `String`.

The following types have standard Json encodings:
`Nil`, `Boolean`, `Float`, `String`, `List` and `Record`.

The `Integer` type has a non-standard Json encoding.

Any type or trait may implement `encodeJson`,
however only the types listed above will be answered by `parseJson`.
For these types `encodeJson` and `parseJson` are partial inverses.

At `Nil`:

```
>>> nil.isJson
true

>>> nil.encodeJson
'null'
```

At `Boolean`:

```
>>> true.isJson
true

>>> true.encodeJson
'true'

>>> false.encodeJson
'false'
```

At `Float`,
note that this encoder preserves the distinction between `Float` and `Integer` values,
it appends a _.0_ to the string format of integer valued floating point values:

```
>>> 3.141.isJson
true

>>> 3.141.encodeJson
'3.141'

>>> 23.0.encodeJson
'23.0'
```

At `Integer`,
note that this is a non-standard encoding if the integer is not small integer valued number:

```
>>> 23L.isJson
true

>>> 23L.encodeJson
'23'

>>> (23L ^ 13L).encodeJson
'504036361936467383'
```

Infinities and not-a-number encode as `nil`:

```
>>> NaN.isJson
true

>>> NaN.encodeJson
'null'

>>> Infinity.encodeJson
'null'

>>> -Infinity.encodeJson
'null'
```

At `String`:

```
>>> 'str'.isJson
true

>>> 'str'.encodeJson
'"str"'
```

At `List`,
all items must have Json encodings:

```
>>> [3.141 23L].encodeJson
'[3.141,23]'

>>> {
>>> 	[1/2 3J4].encodeJson
>>> }.hasError
true
```

At `Record`,
all items must have Json encodings:

```
>>> (x: 3.141, y: 23.0).encodeJson
'{"x":3.141,"y":23.0}'

>>> {
>>> 	(x: 22/7, y: 23.0).encodeJson
>>> }.hasError
true
```

Other dictionary types can be encoded by first translating them to records:

```
>>> let a = ['x' -> 3.141, 'y' -> 23.0];
>>> let b = Record(a);
>>> b.encodeJson
'{"x":3.141,"y":23.0}'

>>> let a = Map['x' -> 3.141, 'y' -> 23.0];
>>> let b = Record(a);
>>> b.encodeJson
'{"x":3.141,"y":23.0}'
```

Not implemented at
`Fraction`,
or `Complex`,
or `Association`:

```
>>> {
>>> 	1/2.encodeJson
>>> }.hasError
true

>>> {
>>> 	1J2.encodeJson
>>> }.hasError
true

>>> {
>>> 	(1 -> 2).encodeJson
>>> }.hasError
true
```

* * *

See also: Json, isJson, parseJson

Guides: Protocol Functions

References:
_Json_
[1](https://www.json.org/json-en.html)

Further Reading: Crockford 2006
