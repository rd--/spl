Headers! : [Object] {

	[Record, headersToRecord] { :self |
		<primitive:
		const a = sl.primitiveValue(_self);
		const r = {};
		a.forEach(
			function(value, key) {
				r[key] = sl.slString(value);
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
		<primitive:
		const a = sl.primitiveValue(_self);
		const b = sl.primitiveValue(_name);
		const r = a.get(b);
		return r ? sl.slString(r) : sl.slNil(null);
		>
	}

	uncheckedIncludesKey { :self :name |
		<primitive:
		const a = sl.primitiveValue(_self);
		const b = sl.primitiveValue(_name);
		return sl.slBoolean(a.has(b));
		>
	}

	uncheckedPut! { :self :name :value |
		<primitive:
		const a = sl.primitiveValue(_self);
		const b = sl.primitiveValue(_name);
		const c = sl.primitiveValue(_value);
		return a.set(b, c);
		>
	}

	uncheckedRemoveKey! { :self :name |
		<primitive:
		const a = sl.primitiveValue(_self);
		const b = sl.primitiveValue(_name);
		return a.delete(b);
		>
	}

}

+Record {

	Headers { :self |
		<primitive:
		return new Headers(_self); /* Headers */
		>
	}

}
