/* Requires: List Record */

Map! : [Object, New, Copy, Store, Equal, Do, At, Indices, Put, Collection, Add, Remove, Dictionary] {

	[Map, identity] { :self |
		self
	}

	[Record, mapToRecord] { :self |
		self.keys.allTrue(isString/1).ifFalse {
			self.error('mapToRecord: non-string keys')
		};
		Record(self.keysAndValues)
	}

	comparator { :self |
		==
	}

	[keys, indices] { :self |
		<primitive:	/* (Map) => List */
		const p1 = _self;
		return Array.from(p1.keys());
		>
	}

	keysAndValuesDo { :self :aFunction/2 |
		<primitive:	/* (Map, BinaryFunction) => Nil */
		const p1 = _self;
		const p2 = _aFunction_2;
		const f = (value, key, _unusedMap) => p2(key, value);
		p1.forEach(f);
		>
		nil
	}

	put! { :self :key :value |
		<primitive:	/* (Map, k, v) -> v */
		const p1 = _self;
		const p2 = _key;
		const p3 = _value;
		p1.set(p2, p3);
		>
		value
	}

	removeAll! { :self |
		<primitive:
		const p1 = _self;
		p1.clear();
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
		<primitive:	/* (Map) -> Map */
		const p1 = _self;
		return new Map(p1);
		>
	}

	size { :self |
		<primitive:	/* (Map) -> Integer */
		const p1 = _self;
		return BigInt(p1.size);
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

	uncheckedMapToRecord { :self |
		Record(self.keysAndValues)
	}

	values { :self |
		<primitive:	/* (Map) -> List */
		const p1 = _self;
		return Array.from(p1.values());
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
					self.error('listToMap: invalid list')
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
			self.error('associationListToMap')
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
			self.error('matrixToMap')
		}
	}

	substitutionSystem { :self :initialCondition :anInteger |
		Map(self).substitutionSystem(initialCondition, anInteger)
	}

	uncheckedMatrixToMap { :self |
		<primitive:	/* (Matrix) -> Map */
		const p1 = _self;
		return new Map(p1);
		>
	}

}

+Void {

	[Map, emptyMap] {
		<primitive:	/* () -> Map */
		return new Map();
		>
	}

}

+Record {

	[Map, recordToMap] { :self |
		Map(self.keysAndValues)
	}

}
