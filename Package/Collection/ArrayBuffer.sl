/* Requires: Float */

ArrayBuffer! : [Object] {

	[ByteArray, arrayBufferToByteArray] { :self |
		<primitive:
		const p1 = sl.primitiveValue(_self);
		return _ByteArray(new Uint8Array(p1));
		>
	}

	[Float32Array, arrayBufferToFloat32Array] { :self |
		<primitive:
		const p1 = sl.primitiveValue(_self);
		return new Float32Array(p1); /* _Float32Array */
		>
	}

	[Float64Array, arrayBufferToFloat64Array] { :self |
		<primitive:
		const p1 = sl.primitiveValue(_self);
		return new Float64Array(p1); /* _Float64Array */
		>
	}

	byteSize { :self |
		<primitive:
		const p1 = sl.primitiveValue(_self);
		return _Integer(BigInt(p1.byteLength));
		>
	}

	isDetached { :self |
		<primitive:
		const p1 = sl.primitiveValue(_self);
		return _Boolean(p1.detached);
		>
	}

	isResizable { :self |
		<primitive:
		const p1 = sl.primitiveValue(_self);
		return _Boolean(p1.resizable);
		>
	}

	maximumByteSize { :self |
		<primitive:
		const p1 = sl.primitiveValue(_self);
		return _Integer(BigInt(p1.maxByteLength));
		>
	}

	size { :self |
		self.shouldNotImplement('size: see byteSize')
	}

}

+[Integer, @SmallInteger] {

	ArrayBuffer { :self |
		<primitive:
		const p1 = sl.primitiveValue(_self);
		return new ArrayBuffer(Number(p1)); /* _ArrayBuffer */
		>
	}

}
