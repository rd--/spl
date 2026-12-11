Record! : [Object, New, Copy, Store, Equal, Json, Do, At, Indices, Put, Collection, Add, Remove, Dictionary] {

	[Dictionary, recordToDictionary] { :self |
		Dictionary(self.associations)
	}

	[Record, identity] { :self |
		self
	}

	atIfAbsent { :self :key :ifAbsent/0 |
		<primitive:
		const a = sl.primitiveValue(_self);
		const b = sl.primitiveValue(_key);
		if(Object.hasOwn(a, b)) {
			return a[b];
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
		const a = sl.primitiveValue(_self);
		return sl.slString(sl.encodeIni(a));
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
		const a = sl.primitiveValue(_self);
		const b = sl.primitiveValue(_key);
		return sl.slBoolean(Object.hasOwn(a, b));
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

	[keys, indices] { :self |
		<primitive:
		const a = sl.primitiveValue(_self);
		return sl.slStringList(Object.keys(a));
		>
	}

	keysAndValuesDo { :self :aFunction/2 |
		<primitive:
		const a = sl.primitiveValue(_self);
		const b = sl.primitiveValue(_aFunction_2);
		const c = (item) => b(sl.slString(item[0.0]), item[1.0]);
		Object.entries(a).forEach(c);
		>
		nil
	}

	printString { :self |
		self.storeStringUsing(printString/1)
	}

	propertyRead { :self :key |
		<primitive:
		const a = sl.primitiveValue(_self);
		const b = sl.primitiveValue(_key);
		return a[b];
		>
	}

	propertyWrite { :self :key :value |
		<primitive:
		const a = sl.primitiveValue(_self);
		const b = sl.primitiveValue(_key);
		a[b] = _value;
		>
		value
	}

	put! { :self :key :value |
		<primitive:
		const a = sl.primitiveValue(_self);
		const b = sl.primitiveValue(_key);
		if(sl.isJsString(b)) {
			a[b] = _value;
			return _value;
		}
		>
		self.error('put!: key not a string', [key, key.typeName])
	}

	removeKeyIfAbsent! { :self :key :aFunction/0 |
		<primitive:
		const a = sl.primitiveValue(_self);
		const b = sl.primitiveValue(_key);
		if(Object.hasOwn(a, b)) {
			const removed = a[b];
			delete a[b];
			return removed;
		}
		>
		aFunction()
	}

	size { :self |
		<primitive:
		const a = sl.primitiveValue(_self);
		return sl.slInteger(BigInt(Object.keys(a).length));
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
		const a = sl.primitiveValue(_self);
		const b = sl.primitiveValue(_key);
		return a[b];
		>
	}

	uncheckedPut! { :self :key :value |
		<primitive:
		const a = sl.primitiveValue(_self);
		const b = sl.primitiveValue(_key);
		a[b] = _value;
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
		const a = sl.primitiveValue(_self);
		const b = (item) => [sl.primitiveValue(item[0]), item[1]];
		const c = a.map(b);
		return sl.slRecord(Object.fromEntries(c));
		>
	}

}

+Void {

	Record {
		<primitive:
		return sl.slRecord(Object.create(null));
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
