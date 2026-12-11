/* Requires: BinaryLargeObject File */

@Url {

	Url { :self |
		self.typeResponsibility('Url')
	}

	directory { :self |
		self.pathName.pathDirectory
	}

	fileName { :self |
		self.pathName.splitOn('/').last
	}

	fileNameWithoutExtensions { :self |
		self.fileName.splitOn('.').first
	}

	fragment { :self |
		<primitive:
		const a = sl.primitiveValue(_self);
		return sl.slString(a.hash);
		>
	}

	host { :self |
		<primitive:
		const a = sl.primitiveValue(_self);
		return sl.slString(a.host);
		>
	}

	hostName { :self |
		<primitive:
		const a = sl.primitiveValue(_self);
		return sl.slString(a.hostname);
		>
	}

	href { :self |
		<primitive:
		const a = sl.primitiveValue(_self);
		return sl.slString(a.href);
		>
	}

	isUrl { :self |
		true
	}

	origin { :self |
		<primitive:
		const a = sl.primitiveValue(_self);
		return sl.slString(a.origin);
		>
	}

	pathName { :self |
		<primitive:
		const a = sl.primitiveValue(_self);
		return sl.slString(a.pathname);
		>
	}

	port { :self |
		<primitive:
		const a = sl.primitiveValue(_self);
		return sl.slString(a.port);
		>
	}

	protocol { :self |
		<primitive:
		const a = sl.primitiveValue(_self);
		return sl.slString(a.protocol);
		>
	}

	query { :self |
		<primitive:
		const a = sl.primitiveValue(_self);
		return sl.slString(a.search);
		>
	}

}

URL! : [Object, Store, Equal, Url] {

	Url { :self |
		self
	}

	password { :self |
		<primitive:
		const a = sl.primitiveValue(_self);
		return sl.slString(a.password);
		>
	}

	queryParameters { :self |
		<primitive:
		const a = sl.primitiveValue(_self);
		return a.searchParams; /* UrlQueryParameters */
		>
	}

	storeString { :self |
		'Url(%)'.format([self.href.storeString])
	}

	userName { :self |
		<primitive:
		const a = sl.primitiveValue(_self);
		return sl.slString(a.username);
		>
	}

}

+@Object {

	isUrl { :self |
		false
	}

}

+String {

	Url { :self |
		<primitive:
		const a = sl.primitiveValue(_self);
		return new URL(a); /* Url */
		>
	}

	Url { :self :base |
		<primitive:
		const a = sl.primitiveValue(_self);
		const b = sl.primitiveValue(_base);
		return new URL(a, b); /* Url */
		>
	}

	decodeUri { :self |
		<primitive:
		const a = sl.primitiveValue(_self);
		return sl.slString(decodeURI(a));
		>
	}

	decodeUriComponent { :self |
		<primitive:
		const a = sl.primitiveValue(_self);
		return sl.slString(decodeURIComponent(a));
		>
	}

	encodeUri { :self |
		<primitive:
		const a = sl.primitiveValue(_self);
		return sl.slString(encodeURI(a));
		>
	}

	encodeUriComponent { :self |
		<primitive:
		const a = sl.primitiveValue(_self);
		return sl.slString(encodeURIComponent(a));
		>
	}

	fileUrl { :self |
		Url('file://' ++ self)
	}

	revokeObjectUrl { :self |
		<primitive:
		const a = sl.primitiveValue(_self);
		URL.revokeObjectURL(a);
		>
		nil
	}

}

+[File, BinaryLargeObject] {

	createObjectUrl { :self |
		<primitive:
		const a = sl.primitiveValue(_self);
		return sl.slString(URL.createObjectURL(a));
		>
	}

}

+[URL, String] {

	fetch { :self |
		<primitive:
		const a = sl.primitiveValue(_self);
		return sl.slPromise(fetch(a));
		>
	}

	fetchBinaryLargeObject { :self |
		self.fetchThen(
			binaryLargeObject/1
		)
	}

	fetchByteArray { :self |
		self.fetchThen(
			byteArray/1
		)
	}

	fetchJson { :self |
		self.fetchThen(
			json/1
		)
	}

	fetchMimeType { :self :mimeType |
		self.fetchThen { :response |
			response.asMimeType(mimeType)
		}
	}

	fetchText { :self |
		self.fetchThen(
			text/1
		)
	}

	fetchTextWithDefault { :self :defaultText |
		self.fetchThenElse(text/1) { :unused |
			defaultText
		}
	}

	fetchThen { :self :onSuccess/1 |
		self.fetchThenElse(onSuccess/1) { :errorCode |
			self.error('Url>>fetchThen', [errorCode])
		}
	}

	fetchThenElse { :self :onSuccess/1 :onError/1 |
		self.fetch.thenElse { :response |
			response.isOkay.if {
				onSuccess(response)
			} {
				onError(response.isOkay)
			}
		} { :reason |
			onError(reason)
		}
	}

}

+URL {

	cachedFetch { :self :cacheName |
		system.caches.atIfPresent(cacheName) { :cache |
			cache.atIfAbsent(self) {
				/* ['cachedFetch: absent', self, cacheName].printLine; */
				self.fetch.thenElse { :response |
					cache.put!(self, response).then { :unused |
						cache.uncheckedMatch(self)
					}
				} { :reason |
					self.error('cachedFetch', [reason])
				}
			}
		}
	}

	cachedFetchMimeType { :self :cacheName :mimeType |
		self.cachedFetch(cacheName).thenElse { :response |
			response.asMimeType(mimeType)
		} { :reason |
			self.error('Url>>cachedFetchMimeType', [reason])
		}
	}

}

+String {

	gitHubFileUrl { :userName :projectName :branch :filePath |
		Url(
			'https://raw.githubusercontent.com/%/%/refs/heads/%/%'.format(
				[
					userName,
					projectName,
					branch,
					filePath
				]
			)
		)
	}

	gitLabFileUrl { :userName :projectName :branch :filePath |
		Url(
			'https://gitlab.com/%/%/-/raw/%/%'.format(
				[
					userName,
					projectName,
					branch,
					filePath
				]
			)
		)
	}

}
