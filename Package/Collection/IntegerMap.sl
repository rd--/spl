IntegerMap : [Object, New, Copy, Store, Equal, Do, At, Indices, Put, Collection, Add, Remove, Dictionary] {

	| map | <Map>

	[keys, indices] { :self |
		self.map.integerKeys
	}

	keysAndValuesDo { :self :aFunction/2 |
		self.map.integerKeysAndValuesDo(aFunction/2)
	}

	size { :self |
		self.map.size
	}

	atIfAbsent { :self :key Integer :ifAbsent/0 |
		self.map.atIfAbsent(key, ifAbsent/0)
	}

	put! { :self :key Integer :value |
		self.map.put!(key, value)
	}

	includesKey { :self :key Integer |
		self.map.includesKey(key)
	}

	removeKeyIfAbsent! { :self :key Integer :aFunction/0 |
		self.map.removeKeyIfAbsent!(key, aFunction/0)
	}

	species { :unused |
		IntegerMap/0.emptySpecies
	}

}

+Map {

	[IntegerMap, mapToIntegerMap] { :self |
		self.keys.allSatisfy(isInteger/1).if {
			uncheckedIntegerMap(self)
		} {
			self.error('mapToIntegerMap: not integer map')
		}
	}

}

+List {

	[IntegerMap, listToIntegerMap] { :self |
		self.listToMap.mapToIntegerMap
	}

}

+Void {

	IntegerMap {
		uncheckedIntegerMap(Map())
	}

}
