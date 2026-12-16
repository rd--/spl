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
		<primitive:	/* (Url) -> String */
		const p1 = _self;
		return p1.hash;
		>
	}

	host { :self |
		<primitive:	/* (Url) -> String */
		const p1 = _self;
		return p1.host;
		>
	}

	hostName { :self |
		<primitive:	/* (Url) -> String */
		const p1 = _self;
		return p1.hostname;
		>
	}

	href { :self |
		<primitive:	/* (Url) -> String */
		const p1 = _self;
		return p1.href;
		>
	}

	isUrl { :self |
		true
	}

	origin { :self |
		<primitive:	/* (Url) -> String */
		const p1 = _self;
		return p1.origin;
		>
	}

	pathName { :self |
		<primitive:	/* (Url) -> String */
		const p1 = _self;
		return p1.pathname;
		>
	}

	port { :self |
		<primitive:	/* (Url) -> String */
		const p1 = _self;
		return p1.port;
		>
	}

	protocol { :self |
		<primitive:	/* (Url) -> String */
		const p1 = _self;
		return p1.protocol;
		>
	}

	query { :self |
		<primitive:	/* (Url) -> String */
		const p1 = _self;
		return p1.search;
		>
	}

}

URL! : [Object, Store, Equal, Url] {

	Url { :self |
		self
	}

	password { :self |
		<primitive:	/* (Url) -> String */
		const p1 = _self;
		return p1.password;
		>
	}

	queryParameters { :self |
		<primitive:	/* (Url) -> UrlQueryParameters */
		const p1 = _self;
		return p1.searchParams;
		>
	}

	storeString { :self |
		'Url(%)'.format([self.href.storeString])
	}

	userName { :self |
		<primitive: /* (Url) -> String */
		const p1 = _self;
		return p1.username;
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
		<primitive:	/* (String) -> Url */
		const p1 = _self;
		return new URL(p1);
		>
	}

	Url { :self :base |
		<primitive:	/* (String, String) -> Url */
		const p1 = _self;
		const p2 = _base;
		return new URL(p1, p2);
		>
	}

	decodeUri { :self |
		<primitive:	/* (String) -> String */
		const p1 = _self;
		return decodeURI(p1);
		>
	}

	decodeUriComponent { :self |
		<primitive:	/* (String) -> String */
		const p1 = _self;
		return decodeURIComponent(p1);
		>
	}

	encodeUri { :self |
		<primitive:	/* (String) -> String */
		const p1 = _self;
		return encodeURI(p1);
		>
	}

	encodeUriComponent { :self |
		<primitive:	/* (String) -> String */
		const p1 = _self;
		return encodeURIComponent(p1);
		>
	}

	fileUrl { :self |
		Url('file://' ++ self)
	}

	revokeObjectUrl { :self |
		<primitive:	/* (String) -> Nil */
		const p1 = _self;
		URL.revokeObjectURL(p1);
		>
		nil
	}

}

+[File, BinaryLargeObject] {

	createObjectUrl { :self |
		<primitive:
		const p1 = _self;
		return URL.createObjectURL(p1);
		>
	}

}

+[URL, String] {

	fetch { :self |
		<primitive:	/* (Url) -> Promise */
		const p1 = _self;
		return fetch(p1);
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
			response.toMimeType(mimeType)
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
			response.toMimeType(mimeType)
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
