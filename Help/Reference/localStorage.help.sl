# localStorage

- _localStorage(system)_

Answer the local `Storage` value of `system`.

```
>>> let s = system.localStorage;
>>> (
>>> 	s.isStorage,
>>> 	s.isDictionary,
>>> 	s.size.isInteger
>>> )
(true, true, true)
```

Check if a key exists,
keys must be of type `String`:

```
>>> system.localStorage
>>> .includesKey('Pi')
false
```

Store a value,
values must be of type `String`:

```
>>> let s = system.localStorage;
>>> s['Pi'] := 1.0.pi.printString;
>>> s.includesKey('Pi')
true
```

Read a value:

```
>>> system.localStorage['Pi']
1.pi.displayString
```

Delete an entry:

```
>>> let s = system.localStorage;
>>> let x = s.removeKey!('Pi');
>>> (x, s.includesKey('Pi'))
(1.0.pi.printString, false)
```

Remove all entries,
this can be useful to force re-fetching:

~~~spl cache
system.localStorage.removeAll!
~~~

* * *

See also: Dictionary, Storage, System, :=, at, includesKey, put, sessionStorage

Guides: System Functions
