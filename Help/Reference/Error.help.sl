# Error

- _Error(s, c)_

`Error` is the `Type` of an error.
Answer an `Error` value with message text _s_ and cause _c_.
The cause can be any object, including another error.

Without cause:

```
>>> Error('Invalid key').name
'Error'

>>> Error('Invalid key').messageText
'Invalid key'

>>> Error('Invalid key').description
'Error: Invalid key'

>>> Error('Invalid key').printString
'*Error* Error: Invalid key'
```

With cause:

```
>>> Error('Invalid key', -1.0).name
'Error'

>>> Error('Invalid key', -1.0).messageText
'Invalid key'

>>> Error('Invalid key', -1.0).description
'Error: Invalid key: -1.0'

>>> Error('Invalid key', -1.0).printString
'*Error* Error: Invalid key: -1.0'
```

Error values cannot be copied:

```
>>> { Error('x').copy }.hasError
true
```

Error values cannot be stored:

```
>>> { Error('x').storeString }.hasError
true
```

* * *

See also: Exception, cause, causeText, description, error, ifError, messageText, name, signal

Guides: Control Functions, Error Functions

References:
_Swift_
[1](https://developer.apple.com/documentation/swift/error)
