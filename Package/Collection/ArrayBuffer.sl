/* Requires: Float */

ArrayBuffer! : [Object] {

	[ByteArray, arrayBufferToByteArray] { :self |
		<primitive:	/* (ArrayBuffer) -> ByteArray */
		const p1 = _self;
		return new Uint8Array(p1);
		>
	}

	[Float32Array, arrayBufferToFloat32Array] { :self |
		<primitive:	/* (ArrayBuffer) -> Float32Array */
		const p1 = _self;
		return new Float32Array(p1);
		>
	}

	[Float64Array, arrayBufferToFloat64Array] { :self |
		<primitive:	/* (ArrayBuffer) -> Float64Array */
		const p1 = _self;
		return new Float64Array(p1);
		>
	}

	byteSize { :self |
		<primitive:	/* (ArrayBuffer) -> Integer */
		const p1 = _self;
		return BigInt(p1.byteLength);
		>
	}

	isDetached { :self |
		<primitive:	/* (ArrayBuffer) -> Boolean */
		const p1 = _self;
		return p1.detached;
		>
	}

	isResizable { :self |	/* (ArrayBuffer) -> Boolean */
		<primitive:
		const p1 = _self;
		return p1.resizable;
		>
	}

	maximumByteSize { :self |
		<primitive:	/* (ArrayBuffer) -> Integer */
		const p1 = _self;
		return BigInt(p1.maxByteLength);
		>
	}

	size { :self |
		self.shouldNotImplement('size: see byteSize')
	}

}

+Integer {

	ArrayBuffer { :self |
		<primitive:	/* (Integer) -> ArrayBuffer */
		const p1 = _self;
		return new ArrayBuffer(Number(p1));
		>
	}

}
