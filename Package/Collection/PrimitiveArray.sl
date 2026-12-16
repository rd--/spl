/* Requires: ByteArray Float32Array Float64Array */

+[ByteArray, Float32Array, Float64Array] {

	BinaryLargeObject { :self :options |
		BinaryLargeObject([self], options)
	}

	BinaryLargeObject { :self |
		BinaryLargeObject([self], Record())
	}

	[List, arrayToList] { :self |
		List(self.size, nil).fillFrom!(self)
	}

	reverse! { :self |
		<primitive:
		const p1 = _self;
		p1.reverse();
		>
		self
	}

	sort! { :self |
		<primitive:
		const p1 = _self;
		p1.sort();
		>
		self
	}

	storeString { :self |
		self.storeStringUsing(storeString/1)
	}

	storeStringUsing { :self :aFunction/1 |
		'%(%)'.format(
			[
				self.typeName,
				List(self).storeStringUsing(storeString/1)
			]
		)
	}

}


+[ByteArray, Float32Array, Float64Array, List] {

	uncheckedAt { :self :index |
		self.uncheckedAtIfAbsent(index) {
			nil
		}
	}

	uncheckedAtIfAbsent { :self :index :ifAbsent/0 |
		self.uncheckedAtIfPresentIfAbsent(index, identity/1) {
			nil
		}
	}

	uncheckedAtIfPresentIfAbsent { :self :index :ifPresent/1 :ifAbsent/0 |
		<primitive:
		const p1 = _self;
		const p2 = _index;
		const p3 = _ifPresent_1;
		const zeroIndex = sl.arrayCheckIndex(p1, p2);
		if (zeroIndex > -1.0) {
			let r = p1[zeroIndex];
			if (r !== undefined) {
				return p3(r);
			}
		}
		>
		ifAbsent()
	}

	uncheckedInsertAt! { :self :anObject :index |
		<primitive:
		const p1 = _self;
		const p2 = _anObject;
		const p3 = Number(_index);
		p1.splice(p3 - 1.0, 0.0, p2);
		>
		anObject
	}

	uncheckedPut! { :self :index :anObject |
		<primitive:
		const p1 = _self;
		const p2 = Number(_index);
		const p3 = _anObject;
		p1[p2 - 1.0] = p3;
		>
		anObject
	}

	uncheckedPutByte! { :self :index :aByte |
		<primitive:
		const p1 = _self;
		const p2 = _index;
		const p3 = Number(_aByte);
		const zeroIndex = sl.arrayCheckIndex(p1, p2);
		if(zeroIndex > -1.0 && p3 >= 0.0 && p3 < 256.0) {
			p1[zeroIndex] = p3;
			return p3;
		}
		>
		self.error('uncheckedPutByte!', [index, aByte])
	}

	uncheckedSortComparing { :self :compareFunction/2 |
		<primitive:
		const p1 = _self;
		const p2 = _compareFunction_2;
		const f = (x, y) => Number(p2(x, y));
		return p1.toSorted(f);
		>
	}

	uncheckedSortComparing! { :self :compareFunction/2 |
		<primitive:
		const p1 = _self;
		const p2 = _compareFunction_2;
		const f = (x, y) => Number(p2(x, y));
		p1.sort(f);
		>
		self
	}

}
