@Cache {

	cache { :self |
		self.typeResponsibility('@Cache>>cache')
	}

	cached { :self :key String :constructor/0 |
		self.cache.atIfAbsentPut!(key, constructor/0)
	}

	whenCached { :self :key String :asyncConstructor/0 |
		self.cache.includesIndex(key).if {
			self.cache[key]
		} {
			asyncConstructor().then { :answer |
				self.cache[key] := answer;
				answer
			}
		}
	}

}

Cache! : [Object] {

	at { :self :key |
		self.shouldNotImplement('at: see atIfPresentIfAbsent')
	}

	atIfAbsent { :self :key :ifAbsent/0 |
		self.atIfPresentIfAbsent(key, identity/1, ifAbsent/0)
	}

	atIfPresent { :self :key :ifPresent/1 |
		self.atIfPresentIfAbsent(key, ifPresent/1) {
			self.error('atIfPresent: key not present')
		}
	}

	atIfPresentIfAbsent { :self :key :ifPresent/1 :ifAbsent/0 |
		let validKey = self.validateKey(key);
		self.uncheckedMatch(validKey).then { :answer |
			answer.isResponse.if {
				ifPresent(answer)
			} {
				ifAbsent()
			}
		}
	}

	includesKey { :self :key |
		self.shouldNotImplement('includesKey: see put! and removeKeyIfAbsent!')
	}

	put! { :self :key :value |
		let validKey = self.validateKey(key);
		let validValue = self.validateValue(value);
		self.uncheckedPut!(validKey, validValue)
	}

	removeKeyIfAbsent! { :self :key :aFunction/0 |
		let validKey = self.validateKey(key);
		self.uncheckedDelete(validKey).then { :answer |
			answer.ifFalse {
				aFunction()
			}
		}
	}

	uncheckedDelete { :self :key |
		<primitive:
		const p1 = sl.primitiveValue(_self);
		const p2 = sl.primitiveValue(_key);
		return _Promise(p1.delete(p2));
		>
	}

	uncheckedMatch { :self :key |
		<primitive:
		const p1 = sl.primitiveValue(_self);
		const p2 = sl.primitiveValue(_key);
		return _Promise(p1.match(p2));
		>
	}

	uncheckedPut! { :self :key :value |
		<primitive:
		const p1 = sl.primitiveValue(_self);
		const p2 = sl.primitiveValue(_key);
		const p3 = sl.primitiveValue(_value);
		return _Promise(p1.put(p2, p3));
		>
	}

	validateKey { :self :key |
		(
			key.isUrl | {
				key.isRequest
			}
		).if {
			key
		} {
			self.error('Cache>>validateKey: key not Url or Request')
		}
	}

	validateValue { :self :value |
		value.isResponse.if {
			value
		} {
			self.error('Cache>>validateValue: value not Response')
		}
	}

}
