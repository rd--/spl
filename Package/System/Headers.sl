Headers! : [Object] {

	[Record, headersToRecord] { :self |
		<primitive:	/* (Headers) -> Record */
		const p1 = _self;
		const r = {};
		p1.forEach(
			function(value, key) {
				r[key] = value;
			}
		);
		return r;
		>
	}

	at { :self :name String |
		self.uncheckedAt(name)
	}

	atIfAbsent { :self :name String :aFunction/0 |
		self.includesKey(name).if {
			self[name]
		} {
			aFunction()
		}
	}

	contentType { :self |
		self.atIfAbsent('Content-Type') {
			''
		}
	}

	includesKey { :self :name String |
		self.uncheckedIncludesKey(name)
	}

	put! { :self :name String :value String |
		self.uncheckedPut!(name, value)
	}

	removeKey! { :self :name String |
		self.uncheckedRemoveKey!(name)
	}

	uncheckedAt { :self :name |
		<primitive:	/* (Headers, String) -> String|Nil */
		const p1 = _self;
		const p2 = _name;
		return p1.get(p2);
		>
	}

	uncheckedIncludesKey { :self :name |
		<primitive:	/* (Headers, String) -> Boolean */
		const p1 = _self;
		const p2 = _name;
		return p1.has(p2);
		>
	}

	uncheckedPut! { :self :name :value |
		<primitive:
		const p1 = _self;
		const p2 = _name;
		const p3 = _value;
		p1.set(p2, p3);
		>
		value
	}

	uncheckedRemoveKey! { :self :name |
		<primitive:
		const p1 = _self;
		const p2 = _name;
		return p1.delete(p2);
		>
	}

}

+Record {

	Headers { :self |
		<primitive:	/* (Record) -> Headers */
		const p1 = _self;
		return new Headers(p1);
		>
	}

}
