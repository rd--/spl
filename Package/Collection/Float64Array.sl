Float64Array! : [Object, New, Copy, Store, Equal, Compare, Do, At, Indices, Put, Collection, Sequence] {

	atIfAbsent { :self :index :ifAbsent/0 |
		<primitive:	/* (Float64Array, Integer, Function) -> Float */
		const p1 = _self;
		const p2 = _index;
		const zeroIndex = sl.arrayCheckIndex(p1, p2);
		if(zeroIndex != -1.0) {
			return p1[zeroIndex];
		}
		>
		ifAbsent()
	}

	collect { :self :aFunction/1 |
		<primitive:
		const p1 = _self;
		const p2 = _aFunction_1;
		const f = function(element, _unusedIndex, _unusedArray) {
			return p2(element)
		};
		return p1.map(f);
		>
	}

	do { :self :aFunction/1 |
		<primitive:
		const p1 = _self;
		const p2 = _aFunction_1;
		const f = function(element, _unusedIndex, _unusedArray) {
			return p2(element)
		};
		p1.forEach(f);
		>
		nil
	}

	encode { :self :littleEndian |
		<primitive:
		const p1 = _self;
		const p2 = _littleEndian;
		return sc.encodeFloat64Array(p1, p2);
		>
	}

	put! { :self :index :anObject |
		<primitive:
		const p1 = _self;
		const p2 = _index;
		const p3 = _anObject;
		if (sl.isJsFloat(p3)) {
			const zeroIndex = sl.arrayCheckIndex(p1, p2);
			if(zeroIndex != -1.0) {
				p1[zeroIndex] = p3;
				return p3;
			}
		}
		>
		self.errorInvalidIndex('put!: invalid index or value not a float', [index, anObject])
	}

	shallowCopy { :self |
		<primitive:
		const p1 = _self;
		return new Float64Array(p1);
		>
	}

	species { :unused |
		zeroFloat64Array/1
	}

	storageType { :unused |
		'Float64'
	}

}

+Integer {

	[Float64Array, constantFloat64Array] { :n :x |
		<primitive:
		const p1 = Number(_n);
		const p2 = Number(_x);
		return new Float64Array(p1).fill(p2);
		>
	}

	zeroFloat64Array { :n |
		Float64Array(n, 0.0)
	}

}

+List {

	[Float64Array, listToFloat64Array] { :self |
		self.atVectorOrElementwise { :aList |
			let floatList = Float(aList);
			floatList.isFloatVector.ifFalse {
				self.error('Float64Array: invalid input')
			};
			floatList.uncheckedFloat64Array
		}
	}

	uncheckedFloat64Array { :self |
		<primitive:
		const p1 = _self;
		return new Float64Array(p1);
		>
	}

}

+Range {

	[Float64Array, rangeToFloat64Array] { :self |
		uncheckedFloat64Array(
			List(self)
		)
	}

}
