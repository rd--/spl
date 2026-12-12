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
		<primitive:
		const a = sl.primitiveValue(_self);
		const b = sl.primitiveValue(_key);
		return sl.slPromise(a.delete(b));
		>
	}

	uncheckedHas { :self :key |
		<primitive:
		const a = sl.primitiveValue(_self);
		const b = sl.primitiveValue(_key);
		return sl.slPromise(a.has(b));
		>
	}

	uncheckedOpen { :self :key |
		<primitive:
		const a = sl.primitiveValue(_self);
		const b = sl.primitiveValue(_key);
		return sl.slPromise(a.open(b));
		>
	}

}
