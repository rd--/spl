Float64Array! : [Object, New, Copy, Store, Equal, Compare, Do, At, Indices, Put, Collection, Sequence] {

	atIfAbsent { :self :index :ifAbsent/0 |
		<primitive:
		const zeroIndex = sl.arrayCheckIndex(_self, _index);
		if(zeroIndex != -1.0) {
			return sl.slFloat(_self[zeroIndex]);
		}
		>
		ifAbsent()
	}

	collect { :self :aFunction/1 |
		<primitive:
		if(_aFunction_1 instanceof Function) {
			return _self.map(
				function(element, _unusedIndex, _unusedArray) {
					return _aFunction_1(
						sl.slFloat(element)
					);
				}
			);
		}
		>
		self.error('collect: not a function')
	}

	do { :self :aFunction/1 |
		<primitive:
		_self.forEach(
			function(item, _unusedIndex, _unusedArray) {
				return _aFunction_1(
					sl.slFloat(item)
				)
			}
		);
		>
		nil
	}

	encode { :self :littleEndian |
		<primitive:
		return sc.encodeFloat64Array(_self, _littleEndian);
		>
	}

	put! { :self :index :anObject |
		<primitive:
		if (sl.isJsFloat(_anObject)) {
			const zeroIndex = sl.arrayCheckIndex(_self, _index);
			if(zeroIndex != -1.0) {
				_self[zeroIndex] = _anObject;
				return _anObject;
			}
		}
		>
		self.errorInvalidIndex('put!: invalid index or value not a float', [index, anObject])
	}

	reverse! { :self |
		<primitive:
		return _self.reverse();
		>
	}

	shallowCopy { :self |
		<primitive:
		return new Float64Array(_self);
		>
	}

	species { :unused |
		zeroFloat64Array/1
	}

	storageType { :unused |
		'Float64'
	}

}

+[Integer, @SmallInteger] {

	[Float64Array, constantFloat64Array] { :n :x |
		<primitive:
		return new Float64Array(Number(_n)).fill(Number(_x));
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
		return new Float64Array(_self);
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
