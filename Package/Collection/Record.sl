Record! : [Object, New, Copy, Store, Equal, Json, Do, At, Indices, Put, Collection, Add, Remove, Dictionary] {

	[Dictionary, recordToDictionary] { :self |
		Dictionary(self.associations)
	}

	[Record, identity] { :self |
		self
	}

	atIfAbsent { :self :aString :ifAbsent/0 |
		<primitive:
		if(Object.hasOwn(_self, _aString)) {
			return _self[_aString];
		}
		>
		ifAbsent()
	}

	comparator { :self |
		==
	}

	concisePrintString { :self |
		self.storeStringUsing(concisePrintString/1)
	}

	encodeIni { :self |
		<primitive:
		return sl.encodeIni(_self);
		>
	}

	[encodeJson, recordToJson] { :self |
		self.deepAllSatisfy(isJson/1).if {
			self.uncheckedEncodeJson
		} {
			self.error('encodeJson: invalid items')
		}
	}

	includesKey { :self :key |
		<primitive:
		return Object.hasOwn(_self, _key);
		>
	}

	[indices, keys] { :self |
		<primitive:
		return Object.keys(_self);
		>
	}

	isJson { :self |
		self.allSatisfy(isJson/1)
	}

	isLiteral { :self |
		self.allSatisfy(isLiteral/1)
	}

	keyType { :unused |
		'String'
	}

	keysAndValuesDo { :self :aFunction/2 |
		<primitive:
		Object.entries(_self).forEach(function(entry) {
			_aFunction_2(entry[0], entry[1]);
		});
		>
		nil
	}

	printString { :self |
		self.storeStringUsing(printString/1)
	}

	propertyRead { :self :aString |
		<primitive:
		return _self[_aString];
		>
	}

	propertyWrite { :self :aString :anObject |
		<primitive:
		return _self[_aString] = _anObject;
		>
	}

	put! { :self :aString :anObject |
		<primitive:
		if(typeof _aString === 'string') {
			_self[_aString] = _anObject;
			return _anObject;
		}
		>
		self.error('put!: key not a string', [aString.typeName])
	}

	removeKeyIfAbsent! { :self :key :aFunction |
		<primitive:
		if(Object.hasOwn(_self, _key)) {
			const removed = _self[_key];
			delete _self[_key];
			return removed;
		} else {
			return _aFunction();
		}
		>
	}

	size { :self |
		<primitive:
		return sl.jsFloatToInteger(
			Object.keys(_self).length
		);
		>
	}

	species { :self |
		Record/0.emptySpecies
	}

	storeString { :self |
		self.storeStringUsing(storeString/1)
	}

	storeStringUsing { :self :aFunction/1 |
		let formatKey = { :k |
			k.includes(' ').if {
				k.storeString
			} {
				k
			}
		};
		self.storeStringLiteral(
			'(:)',
			'(', ')',
			formatKey/1, ': ', aFunction/1
		)
	}

	uncheckedAt { :self :key |
		<primitive:
		return _self[_key];
		>
	}

	uncheckedPut! { :self :key :value |
		<primitive:
		_self[_key] = _value;
		>
		value
	}

	values { :self |
		<primitive:
		return Object.values(_self);
		>
	}

}

+List {

	Record { :self |
		self.isAssociationList.if {
			self.collect(keyAndValue/1).matrixToRecord
		} {
			self.matrixToRecord
		}
	}

	matrixToRecord { :self |
		self.allSatisfy { :each |
			each.isList & {
				each.size = 2 & {
					each.at(1).isString
				}
			}
		}.if {
			self.uncheckedMatrixToRecord
		} {
			self.error('List>>matrixToRecord')
		}
	}

	uncheckedMatrixToRecord { :self |
		<primitive:
		return Object.fromEntries(_self);
		>
	}

}

+Void {

	Record {
		<primitive:
		return Object.create(null);
		>
	}

}

+String {

	parseUnquotedAttributeList { :self |
		self.words.collect { :each |
			let parts = each.splitOn('=');
			parts[1] -> (parts.size = 1).if {
				'true'
			} {
				parts[2]
			}
		}.Record
	}

}
