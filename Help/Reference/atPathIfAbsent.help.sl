# atPathIfAbsent

- _atPathIfAbsent(c, [i₁ i₂ …], f/0)_

The indices _i_ describe a path of accesses into the collection _i_,
taken in sequence.
Also called a Cartesian index.

At empty `Record`:

```
>>> (:).atPathIfAbsent(['x']) { 0 }
0
```

A one-element path at a `Record`:

```
>>> (x: 1).atPathIfAbsent(['x']) { 0 }
1

>>> (x: 1).atPathIfAbsent(['z']) { 0 }
1
```

A two-element path at a nested `Record`:

```
>>> (x: (y: 1))
>>> .atPathIfAbsent(['x' 'y']) { 0 }
1

>>> (x: (z: 1))
>>> .atPathIfAbsent(['x' 'y']) { 0 }
0
```

Only the final index may be absent,
otherwise it is an error:

```
>>> (x: (y: (z: 1)))
>>> .atPathIfAbsent(['x' 'y' '?']) { 0 }
0

>>> {
>>> 	(x: (y: (z: 1)))
>>> 	.atPathIfAbsent(['x' '?' 'z']) { 0 }
>>> }.hasError
true
```

See instead `atPathOrNil`:

```
>>> (x: (y: (z: 1)))
>>> .atPathOrNil(['x' '?' 'z'])
nil
```

It is an error if the path is empty:

```
>>> {
>>> 	(x: 1).atPathIfAbsent([]) { 0 }
>>> }.hasError
true
```

* * *

See also: atPath

Guides: Indexing Functions
