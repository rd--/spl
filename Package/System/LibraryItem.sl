/* Requires: CacheStorage Url */

LibraryItem : [Object] {

	| name category url mimeType parser unparsedContents parsedContents | <String>

	cachedFetch { :self |
		Url(self.url).cachedFetchMimeType(
			'SplLibraryItems',
			self.mimeType
		).thenElse { :answer |
			self.unparsedContents := answer;
			self
		} { :reason |
			['LibraryItem>>cachedFetch', reason].printLine;
			self.error('LibraryItem>>cachedFetch', [self, reason])
		}
	}

	clearCache { :self |
		system.caches.atIfPresent('SplLibraryItems') { :cache |
			cache.removeKeyIfAbsent!(Url(self.url)) {
				self.error('clearCache: no such key')
			}
		}
	}

	contents { :self |
		self.unparsedContents.ifNil {
			self.error('contents: not acquired')
		};
		self.parsedContents.ifNil {
			let f/1 = self.parser;
			self.parsedContents := f(self.unparsedContents)
		};
		self.parsedContents
	}

	printString { :self |
		'LibraryItem(%, %, %, %)'.format(
			[
				self.name,
				self.category,
				self.url,
				self.mimeType
			]
		)
	}

	request { :self |
		Promise { :resolve/1 :reject/1 |
			self.unparsedContents.ifNotNil {
				resolve(self.contents)
			} {
				self.cachedFetch.thenElse { :unused |
					resolve(self.contents)
				} { :message |
					reject(message)
				}
			}
		}
	}

	require { :self |
		self.unparsedContents.ifNil {
			self.request;
			self.error('require: item not on shelf, requested')
		} {
			self.contents
		}
	}

}

+String {

	LibraryItem { :name :category :url :mimeType :parser |
		uncheckedLibraryItem(name, category, url, mimeType, parser, nil, nil)
	}

}

+Record {

	[LibraryItem, recordToLibraryItem] { :self |
		LibraryItem(
			self['name'],
			self['category'],
			self['url'],
			self['mimeType'],
			self['parser']
		)
	}

}

+System {

	addLibraryItem { :self :libraryItem |
		let key = libraryItem.name;
		self.library.includesKey(key).ifTrue {
			self.error('addLibraryItem: item exists', [key])
		};
		self.library[key] := libraryItem;
		libraryItem.cachedFetch;
		libraryItem
	}

	awaitLibraryItem { :self :name :aFunction/0 |
		self.requestLibraryItem(name).thenElse { :unused |
			aFunction()
		} { :reason |
			self.error('awaitLibraryItem: failure', [reason])
		}
	}

	awaitLibraryItems { :self :names :aFunction/0 |
		names.collect { :each |
			self.requestLibraryItem(each)
		}.allFulfilled.thenElse { :unused |
			aFunction()
		} { :reason |
			self.error('awaitLibraryItems: failure', [reason])
		}
	}

	includesLibraryItem { :self :name |
		self.library.includesKey(name)
	}

	library { :self |
		self.cached('library') {
			Record()
		}
	}

	libraryItem { :self :name |
		self.library[name]
	}

	requestLibraryItem { :self :name |
		self.library.atIfPresentIfAbsent(name) { :item |
			item.request
		} {
			self.error('requestLibraryItem: does not exist', [name])
		}
	}

	requestLibraryItems { :self :names |
		names.collect { :each |
			self.requestLibraryItem(each)
		}.Promise
	}

	requireLibraryItem { :self :name |
		self.library.atIfPresentIfAbsent(name) { :item |
			item.require
		} {
			self.error('requireLibraryItem: does not exist', [name])
		}
	}

}
