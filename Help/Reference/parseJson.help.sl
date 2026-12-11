# parseJson

- _parseJson(s, f/0)_

Answer the value represented by the `Json` encoded the string _s_.
In the binary case an else clause is specified as the no-argument function _f_.
If no else clause is given an `error` is signalled.

Parse `Nil`:

```
>>> 'null'.parseJson
nil
```

Parse `Boolean`:

```
>>> ['true' 'false'].collect(parseJson/1)
[true false]

>>> '[true, false]'.parseJson
[true false]
```

Parse `Float`:

```
>>> ['3.141' '23.0'].collect(parseJson/1)
[3.141 23.0]

>>> '[3.141, 23.0]'.parseJson
[3.141 23.0]
```

Parse `Integer`,
parses non-standard large integers:

```
>>> ['23' '504036361936467383']
>>> .collect(parseJson/1)
[23L 504036361936467383L]

>>> '[23, 504036361936467383]'
>>> .parseJson
[23L 504036361936467383L]

>>> 504036361936467383.0
504036361936467400.0
```

Parse `String`:

```
>>> '"str"'.parseJson
'str'
```

Parse `List`:

```
>>> '[3.141,23]'.parseJson
[3.141, 23]
```

Parse `Record`:

```
>>> '{"x":3.141,"y":23}'.parseJson
(x: 3.141, y: 23.0)
```

If the input is not a valid Json `String` the else clause is evaluated,
or and `Error` is signalled:

```
>>> 'invalid'.parseJson { nil }
nil

>>> {
>>> 	'invalid'.parseJson
>>> }.hasError
true
```

* * *

See also: Json, encodeJson, isJson

Guides: Protocol Functions

Categories: Protocol
