# json

- _json(r)_

Answer a `Promise` that will hold the Json value encoded in the response _r_.

_Note_:
This does not use the ordinary Json parser at `Response`,
instead it reads the response `text` and calls `parseJson`.
This means that integer values are read as `Integer` objects.

* * *

See also: Json, Response, blob, byteArray, parseJson, text

Guides: Protocol Functions

Categories: Accessing
