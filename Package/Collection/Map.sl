/* Requires: List Record */

Map! : [Object, New, Copy, Store, Equal, Do, At, Indices, Put, Collection, Add, Remove, Dictionary] {

	[Map, identity] { :self |
		self
	}

	comparator { :self |
		==
	}

	integerKeyPut! { :self :key Integer :value |
		self.uncheckedPut!(key, value)
	}

	integerKeys { :self |
		<primitive:
		const a = sl.primitiveValue(_self);
		return sl.slIntegerList(Array.from(a.keys()));
		>
	}

	integerKeysAndValuesDo { :self :aFunction/2 |
		<primitive:
		const a = sl.primitiveValue(_self);
		const b = sl.primitiveValue(_aFunction_2);
		const c = (value, key, _unusedMap) => b(sl.slInteger(key), value);
		a.forEach(c);
		>
		nil
	}

	[keys, indices] { :self |
                <primitive:
		const a = sl.primitiveValue(_self);
		return sl.slInferType(Array.from(a.keys()), 'Map>>keys');
		>
	}

	keysAndValuesDo { :self :aFunction/2 |
		<primitive:
		const a = sl.primitiveValue(_self);
		const b = sl.primitiveValue(_aFunction_2);
		const c = (value, key, _unusedMap) => b(sl.slInferType(key, 'Map>>keysAndValuesDo'), value);
		a.forEach(c);
		>
		nil
	}

	put! { :self :key :value |
		self.uncheckedPut!(key, value)
	}

	removeAll! { :self |
		<primitive:
		const a = sl.primitiveValue(_self);
		a.clear();
		>
		nil
	}

	reverse { :self |
		let answer = Map();
		self.keysAndValuesDo { :key :value |
			answer.add!(value -> key)
		};
		answer
	}

	shallowCopy { :self |
		<primitive:
		const a = sl.primitiveValue(_self);
		return sl.slMap(new Map(a));
		>
	}

	size { :self |
		<primitive:
		const a = sl.primitiveValue(_self);
		return sl.slInteger(BigInt(a.size));
		>
	}

	species { :unused |
		Map/0.emptySpecies
	}

	storeString { :self |
		'Map(%)'.format([self.keysAndValues.storeString])
	}

	storeStringLiteral { :self |
		self.storeStringLiteral('[:]', '[', ']', storeString/1, ': ', storeString/1)
	}

	stringKeyPut! { :self :key String :value |
		self.uncheckedPut!(key, value)
	}

	stringKeys { :self |
		<primitive:
		const a = sl.primitiveValue(_self);
		return sl.slStringList(Array.from(a.keys()));
		>
	}

	stringKeysAndValuesDo { :self :aFunction/2 |
		<primitive:
		const a = sl.primitiveValue(_self);
		const b = sl.primitiveValue(_aFunction_2);
		const c = (value, key, _unusedMap) => b(sl.slString(key), value);
		a.forEach(c);
		>
		nil
	}

	uncheckedMapToRecord { :self |
		Record(self.keysAndValues)
	}

	uncheckedPut! { :self :key :value |
		<primitive:
		const a = sl.primitiveValue(_self);
		const b = sl.primitiveValue(_key);
		a.set(b, _value);
		>
		value
	}

	values { :self |
		<primitive:
		const a = sl.primitiveValue(_self);
		return sl.slList(Array.from(a.values()));
		>
	}

}

+List {

	[Map, listToMap] { :self |
		self.isEmpty.if {
			Map()
		} {
			self.anyOne.isAssociation.if {
				self.associationListToMap
			} {
				self.isMatrix.if {
					self.matrixToMap
				} {
					self.error('Map: invalid list')
				}
			}
		}
	}

	associationListToMap { :self |
		self.isAssociationList.if {
			self.collect(
				keyAndValue/1
			).matrixToMap
		} {
			self.error('List>>associationListToMap')
		}
	}

	matrixToMap { :self |
		let [_, m] = self.dimensions;
		(m = 2).if {
			self.allTrue { :each |
				each[1].isImmediate
			};
			self.uncheckedMatrixToMap
		} {
			self.error('List>>matrixToMap')
		}
	}

	substitutionSystem { :self :initialCondition :anInteger |
		Map(self).substitutionSystem(initialCondition, anInteger)
	}

	uncheckedMatrixToMap { :self |
		<primitive:
		const a = sl.primitiveValue(_self);
		return sl.slMap(new Map(a));
		>
	}

}

+Void {

	Map {
		<primitive:
		return sl.slMap(new Map());
		>
	}

}

+Record {

	[Map, recordToMap] { :self |
		Map(self.keysAndValues)
	}

}
