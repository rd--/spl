# format

- _format(s, [x₁ x₂ …])_

Answer a `String` that is like the string _s_,
but where _%_ characters are replaced with items from the sequence _x_.
Items in _x_ are formatted using `displayString`.

```
>>> 'pi=% & e=%'.format([3.141 2.718])
'pi=3.141 & e=2.718'

>>> '11^11=%'.format([11 ^ 11])
'11^11=285311670611'
```

There are no directives to modify item formatting,
instead we can adapt the items:

```
>>> '`pi` = % and `e` = %.'
>>> .format([1.pi, 1.e].round(1.0E-4))
'`pi` = 3.1416 and `e` = 2.7183.'
```

Format `Boolean`:

```
>>> '% > % = %'.format([3, 4, 3 > 4])
'3 > 4 = false'
```

Format `String`, unquoted:

```
>>> '% ≺ % = %'.format(
>>> 	[
>>> 		'pqr',
>>> 		'xyz',
>>> 		'pqr'.precedes('xyz')
>>> 	]
>>> )
'pqr ≺ xyz = true'
```

* * *

See also: String, riffle, splitOn, stringCatenate

Guides: Printing Functions, String Functions

References:
_Common Lisp_
[1](http://www.ai.mit.edu/projects/iiip/doc/CommonLISP/HyperSpec/Body/fun_format.html),
_Python_
[1](https://docs.python.org/3/builtins/stdtypes.html#str.format),
_SuperCollider_
[1](https://doc.sccode.org/Classes/String.html#-format)
