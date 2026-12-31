TypedMap : [Object, New, Copy, Equal, Do, At, Indices, Put, Collection, Add, Remove, Dictionary] {

	| untypedMap keyPredicate valuePredicate | <Map>

	atIfAbsent { :self :key :ifAbsent/0 |
		self.typeCheckKey(key);
		self.untypedMap.atIfAbsent(key, ifAbsent/0)
	}

	includesKey { :self :key |
		self.typeCheckKey(key);
		self.untypedMap.includesKey(key)
	}

	[keys, indices] { :self |
		self.untypedMap.keys
	}

	keysAndValuesDo { :self :aFunction/2 |
		self.untypedMap.keysAndValuesDo(aFunction/2)
	}

	put! { :self :key :value |
		self.typeCheckKey(key);
		self.typeCheckValue(value);
		self.untypedMap.put!(key, value)
	}

	removeKeyIfAbsent! { :self :key :aFunction/0 |
		self.typeCheckKey(key);
		self.untypedMap.removeKeyIfAbsent!(key, aFunction/0)
	}

	size { :self |
		self.untypedMap.size
	}

	species { :self |
		{ :unused |
			TypedMap(Map(), self.keyPredicate, self.valuePredicate)
		}
	}

	typeCheckKey { :self :key |
		let isValid/1 = self.keyPredicate;
		isValid(key).ifFalse {
			self.error('typeCheckKey: invalid key', [key])
		};
		key
	}

	typeCheckKeysAndValues { :self |
		let isValidKey/1 = self.keyPredicate;
		let isValidValue/1 = self.valuePredicate;
		self.keysAndValuesDo { :key :value |
			isValidKey(key).ifFalse {
				self.error('typeCheckKeysAndValues: invalid key', [key])
			};
			isValidValue(value).ifFalse {
				self.error('typeCheckKeysAndValues: invalid value', [value])
			}
		};
		self
	}

	typeCheckValue { :self :value |
		let isValid/1 = self.valuePredicate;
		isValid(value).ifFalse {
			self.error('typeCheckValue: invalid value', [value])
		};
		value
	}

}

+Map {

	mapToTypedMap { :self :keyPredicate/1 :valuePredicate/1 |
		TypedMap(self.copy, keyPredicate/1, valuePredicate/1).typeCheckKeysAndValues
	}

	nonCopyingMapToTypedMap { :self :keyPredicate/1 :valuePredicate/1 |
		TypedMap(self, keyPredicate/1, valuePredicate/1).typeCheckKeysAndValues
	}

}

+List {

	[IntegerMap, listToIntegerMap] { :self |
		nonCopyingMapToTypedMap(Map(self), isInteger/1, true.constant)
	}

	[StringMap, listToStringMap] { :self |
		nonCopyingMapToTypedMap(Map(self), isString/1, true.constant)
	}

}
