/* Requires: Float */

ArrayBuffer! : [Object] {

	[ByteArray, arrayBufferToByteArray] { :self |
		<primitive:
		return new Uint8Array(_self);
		>
	}

	[Float32Array, arrayBufferToFloat32Array] { :self |
		<primitive:
		return new Float32Array(_self);
		>
	}

	[Float64Array, arrayBufferToFloat64Array] { :self |
		<primitive:
		return new Float64Array(_self);
		>
	}

	byteSize { :self |
		<primitive:
		return sl.jsFloatToInteger(
			_self.byteLength
		);
		>
	}

	isDetached { :self |
		<primitive:
		return _self.detached;
		>
	}

	isResizable { :self |
		<primitive:
		return _self.resizable;
		>
	}

	maxByteSize { :self |
		<primitive:
		return sl.jsFloatToInteger(
			_self.maxByteLength
		);
		>
	}

	size { :self |
		self.shouldNotImplement('size: see byteSize')
	}

}

+[Integer, @SmallInteger] {

	ArrayBuffer { :self |
		<primitive:
		return new ArrayBuffer(
			sl.jsIntegerToFloat(_self)
		);
		>
	}

}
