Record! : [Object, New, Copy, Store, Equal, Json, Do, At, Indices, Put, Collection, Add, Remove, Dictionary] {

	[Dictionary, recordToDictionary] { :self |
		Dictionary(self.associations)
	}

	[Record, identity] { :self |
		self
	}

	atIfAbsent { :self :key :ifAbsent/0 |
		<primitive:
		const p1 = _self;
		const p2 = _key;
		if(Object.hasOwn(p1, p2)) {
			return p1[p2];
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
		<primitive:	/* (Record) -> String */
		const p1 = _self;
		return sl.encodeIni(p1);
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
		<primitive:	/* (Record) -> Boolean */
		const p1 = _self;
		const p2 = _key;
		return Object.hasOwn(p1, p2);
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
		<primitive:	/* (Record) -> String[] */
		const p1 = _self;
		return Object.keys(p1);
		>
	}

	keysAndValuesDo { :self :aFunction/2 |
		<primitive:
		const p1 = _self;
		const p2 = _aFunction_2;
		const f = (item) => p2(item[0.0], item[1.0]);
		Object.entries(p1).forEach(f);
		>
		nil
	}

	printString { :self |
		self.storeStringUsing(printString/1)
	}

	propertyRead { :self :key |
		<primitive:
		const p1 = _self;
		const p2 = _key;
		return p1[p2];
		>
	}

	propertyWrite { :self :key :value |
		<primitive:
		const p1 = _self;
		const p2 = _key;
		const p3 = _value;
		p1[p2] = p3;
		>
		value
	}

	put! { :self :key :value |
		<primitive:
		const p1 = _self;
		const p2 = _key;
		const p3 = _value;
		if(sl.isJsString(p2)) {
			p1[p2] = p3;
			return p3;
		}
		>
		self.error('put!: key not a string', [key, key.typeName])
	}

	removeKeyIfAbsent! { :self :key :aFunction/0 |
		<primitive:
		const p1 = _self;
		const p2 = _key;
		if(Object.hasOwn(p1, p2)) {
			const removed = p1[p2];
			delete p1[p2];
			return removed;
		}
		>
		aFunction()
	}

	size { :self |
		<primitive:	/* (Record) -> Integer */
		const p1 = _self;
		return BigInt(Object.keys(p1).length);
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
		const p1 = _self;
		const p2 = _key;
		return p1[p2];
		>
	}

	uncheckedPut! { :self :key :value |
		<primitive:
		const p1 = _self;
		const p2 = _key;
		const p3 = _value;
		p1[p2] = p3;
		>
		value
	}

	values { :self |
		<primitive:
		const p1 = _self;
		return Object.values(p1);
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
		<primitive:	/* (List) -> Record */
		const p1 = _self;
		return Object.fromEntries(p1);
		>
	}

}

+Void {

	Record {
		<primitive:	/* () -> Record */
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
