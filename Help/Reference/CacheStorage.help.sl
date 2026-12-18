# CacheStorage

A `Type` that holds a dictionary of `Cache` values.

The `caches` method answers the `CacheStorage` of the `system`.

`LibraryItem`s are cached at the key 'SplLibrary':

~~~spl async
system
.caches
.atIfPresent('SplLibrary') { :cache |
	cache.isCache
}
~~~

Delete cache:

~~~spl async
system
.caches
.removeKeyIfAbsent!('SplLibrary') {
	'No such key'.printLine
}
~~~

* * *

See also: Cache, LibraryItem, System, caches, system

Guides: System Functions

References:
_W3c_
[1](https://w3c.github.io/ServiceWorker/#cachestorage-interface)
