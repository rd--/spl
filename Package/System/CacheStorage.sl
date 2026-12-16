CacheStorage! : [Object] {

	atIfAbsent { :self :key String :ifAbsent/0 |
		self.includesKey(key).then { :answer |
			answer.if {
				self.uncheckedOpen(key)
			} {
				ifAbsent()
			}
		}
	}

	atIfPresent { :self :key String :ifPresent/1 |
		self.uncheckedOpen(key).then { :cache |
			ifPresent(cache)
		}
	}

	includesKey { :self :key String |
		self.uncheckedHas(key)
	}

	removeKeyIfAbsent! { :self :key :ifAbsent/0 |
		self.includesKey(key).then { :answer |
			answer.if {
				self.uncheckedDelete(key)
			} {
				ifAbsent()
			}
		}
	}

	uncheckedDelete { :self :key |
		<primitive:	/* CacheStorage -> Promise */
		const p1 = _self;
		const p2 = _key;
		return p1.delete(p2);
		>
	}

	uncheckedHas { :self :key |
		<primitive:	/* CacheStorage -> Promise<Boolean> */
		const p1 = _self;
		const p2 = _key;
		return p1.has(p2);
		>
	}

	uncheckedOpen { :self :key |
		<primitive:	/* CacheStorage -> Promise */
		const p1 = _self;
		const p2 = _key;
		return p1.open(p2);
		>
	}

}
