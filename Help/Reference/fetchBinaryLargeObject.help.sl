# fetchBinaryLargeObject

- _fetchBinaryLargeObject(u)_

Answer a `Promise` that will resolve to a `BinaryLargeObject` having the contents of _u_.

~~~spl async
system
.splUrl('Help/Image/constantImage-B.png')
.fetchBinaryLargeObject
.then { :aBinaryLargeObject |
	aBinaryLargeObject
	.arrayBuffer
	.then { :anArrayBuffer |
		anArrayBuffer
		.ByteArray
		.base64Encode
	}
}
~~~

* * *

See also: Url, fetch, fetchByteArray, fetchJson, fetchText

Guides: Network Functions
