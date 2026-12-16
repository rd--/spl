Float32Array! : [Object, New, Copy, Store, Equal, Compare, Do, At, Indices, Put, Collection, Sequence] {

	atIfAbsent { :self :index :ifAbsent/0 |
		<primitive:	/* (Float32Array, Integer, Function) -> Float */
		const p1 = _self;
		const p2 = _index;
		const zeroIndex = sl.arrayCheckIndex(p1, p2);
		if(zeroIndex != -1.0) {
			return p1[zeroIndex];
		}
		>
		ifAbsent()
	}

	buffer { :self |
		<primitive:
		const p1 = _self;
		return p1.buffer;
		>
	}

	collect { :self :aFunction/1 |
		<primitive:
		const p1 = _self;
		const p2 = _aFunction_1;
		const f = (item, _unusedIndex, _unusedArray) => p2(item);
		return p1.map(f);
		>
	}

	do { :self :aFunction/1 |
		<primitive:
		const p1 = _self;
		const p2 = _aFunction_1;
		const f = (item, _unusedIndex, _unusedArray) => p2(item);
		p1.forEach(f);
		>
		nil
	}

	encode { :self :littleEndian |
		<primitive:	/* (Float32Array, Boolean) -> ByteArray */
		const p1 = _self;
		const p2 = _littleEndian;
		return sc.encodeFloat32Array(p1, p2);
		>
	}

	put! { :self :index :aFloat |
		<primitive:
		const p1 = _self;
		const p2 = _index;
		const p3 = _aFloat;
		if (sl.isJsFloat(p3)) {
			const zeroIndex = sl.arrayCheckIndex(p1, p2);
			if(zeroIndex != -1.0) {
				p1[zeroIndex] = p3;
				return p3;
			}
		}
		>
		self.errorInvalidIndex('put!: invalid index or value not a float', [index, aFloat])
	}

	reverse! { :self |
		<primitive:
		const p1 = _self;
		p1.reverse();
		>
		self
	}

	shallowCopy { :self |
		<primitive:
		const p1 = _self;
		return new Float32Array(p1);
		>
	}

	species { :unused |
		zeroFloat32Array/1
	}

	storageType { :unused |
		'Float32'
	}

}

+Integer {

	[Float32Array, constantFloat32Array] { :self :aFloat |
		<primitive:
		const p1 = _self;
		const p2 = _aFloat;
		if (sl.isJsFloat(p2)) {
			return new Float32Array(Number(p1)).fill(p2);
		}
		>
		self.error('Integer>>Float32Array: not Float', [aFloat])
	}

	zeroFloat32Array { :self |
		Float32Array(self, 0.0)
	}

}

+ArrayBuffer {

	arrayBufferToFloat32Array { :self :byteOffset SmallInteger :size SmallInteger |
		self.uncheckedArrayBufferToFloat32Array(byteOffset, size)
	}

	uncheckedArrayBufferToFloat32Array { :self :byteOffset :size |
		<primitive:
		const p1 = _self;
		const p2 = _byteOffset;
		const p3 = _size;
		return new Float32Array(p1, p2, p3);
		>
	}

}

+List {

	[Float32Array, listToFloat32Array] { :self |
		self.atVectorOrElementwise { :v FloatVector |
			v.uncheckedFloat32Array
		}
	}

	uncheckedFloat32Array { :self |
		<primitive:
		const p1 = _self;
		return new Float32Array(p1);
		>
	}

}

+Range {

	[Float32Array, rangeToFloat32Array] { :self |
		Float32Array(self.List)
	}

}
