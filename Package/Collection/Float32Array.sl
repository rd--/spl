Float32Array! : [Object, New, Copy, Store, Equal, Compare, Do, At, Indices, Put, Collection, Sequence] {

	atIfAbsent { :self :index :ifAbsent/0 |
		<primitive:
		const zeroIndex = sl.arrayCheckIndex(_self, _index);
		if(zeroIndex != -1.0) {
			return sl.float(_self[zeroIndex]);
		}
		>
		ifAbsent()
	}

	buffer { :self |
		<primitive:
		return _self.buffer;
		>
	}

	collect { :self :aFunction/1 |
		<primitive:
		if(_aFunction_1 instanceof Function) {
			return _self.map(
				function(element, _unusedIndex, _unusedArray) {
					return _aFunction_1(
						sl.float(element)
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
					sl.float(item)
				)
			}
		);
		>
		nil
	}

	encode { :self :littleEndian |
		<primitive:
		return sc.encodeFloat32Array(_self, _littleEndian);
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
		return new Float32Array(_self);
		>
	}

	species { :unused |
		zeroFloat32Array/1
	}

	storageType { :unused |
		'Float32'
	}

}

+[Integer, @SmallInteger] {

	[Float32Array, constantFloat64Array] { :n :x |
		<primitive:
		return new Float32Array(
			sl.jsIntegerToFloat(_n)
		).fill(
			sl.jsAssertIsFloat(_x)
		);
		>
	}

	zeroFloat32Array { :n |
		Float32Array(n, 0.0)
	}

}

+ArrayBuffer {

	arrayBufferToFloat32Array { :self :byteOffset :size |
		<primitive:
		return new Float32Array(
			_self,
			sl.jsIntegerToFloat(_byteOffset),
			sl.jsIntegerToFloat(_size)
		);
		>
	}

}

+List {

	[Float32Array, listToFloat32Array] { :self |
		self.atVectorOrElementwise { :aList |
			let floatList = Float(aList);
			floatList.isFloatVector.if {
				floatList.uncheckedFloat32Array
			} {
				self.error('List>>Float32Array')
			}
		}
	}

	uncheckedFloat32Array { :self |
		<primitive:
		return new Float32Array(_self);
		>
	}

}

+Range {

	[Float32Array, rangeToFloat32Array] { :self |
		Float32Array(self.List)
	}

}
