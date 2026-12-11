Float32Array! : [Object, New, Copy, Store, Equal, Compare, Do, At, Indices, Put, Collection, Sequence] {

	atIfAbsent { :self :index :ifAbsent/0 |
		<primitive:
		const a = sl.primitiveValue(_self);
		const b = sl.primitiveValue(_index);
		const zeroIndex = sl.arrayCheckIndex(a, b);
		if(zeroIndex != -1.0) {
			return sl.slFloat(a[zeroIndex]);
		}
		>
		ifAbsent()
	}

	buffer { :self |
		<primitive:
		const a = sl.primitiveValue(_self);
		return a.buffer;
		>
	}

	collect { :self :aFunction/1 |
		<primitive:
		const a = sl.primitiveValue(_self);
		const b = sl.primitiveValue(_aFunction_1);
		const c = (item, _unusedIndex, _unusedArray) => b(sl.slFloat(item));
		return sl.slByteArray(a.map(c));
		>
	}

	do { :self :aFunction/1 |
		<primitive:
		const a = sl.primitiveValue(_self);
		const b = sl.primitiveValue(_aFunction_1);
		const c = (item, _unusedIndex, _unusedArray) => b(sl.slFloat(item));
		a.forEach(c);
		>
		nil
	}

	encode { :self :littleEndian |
		<primitive:
		const a = sl.primitiveValue(_self);
		const b = sl.primitiveValue(_littleEndian);
		return sl.slByteArray(sc.encodeFloat32Array(a, b));
		>
	}

	put! { :self :index :aFloat |
		<primitive:
		const a = sl.primitiveValue(_self);
		const b = sl.primitiveValue(_index);
		const c = sl.primitiveValue(_aFloat);
		if (sl.isJsFloat(c)) {
			const zeroIndex = sl.arrayCheckIndex(a, b);
			if(zeroIndex != -1.0) {
				a[zeroIndex] = c;
				return _aFloat;
			}
		}
		>
		self.errorInvalidIndex('put!: invalid index or value not a float', [index, aFloat])
	}

	reverse! { :self |
		<primitive:
		const a = sl.primitiveValue(_self);
		a.reverse();
		>
		self
	}

	shallowCopy { :self |
		<primitive:
		const a = sl.primitiveValue(_self);
		return sl.slByteArray(new Float32Array(a));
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

	[Float32Array, constantFloat32Array] { :self :aFloat |
		<primitive:
		const a = sl.primitiveValue(_self);
		const b = sl.primitiveValue(_aFloat);
		if (sl.isJsFloat(b)) {
			const c = new Float32Array(Number(a)).fill(b);
			return sl.slFloat32Array(c);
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
		const a = sl.primitiveValue(_self);
		const b = sl.primitiveValue(_byteOffset);
		const c = sl.primitiveValue(_size);
		return sl.slFloat32Array(new Float32Array(a, b, c));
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
		const a = sl.primitiveValue(_self);
		return sl.slFloat32Array(new Float32Array(a));
		>
	}

}

+Range {

	[Float32Array, rangeToFloat32Array] { :self |
		Float32Array(self.List)
	}

}
