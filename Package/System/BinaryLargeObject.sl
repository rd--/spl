/* Requires: Object */

@BinaryLargeObject {

	arrayBuffer { :self |
		<primitive:
		const a = sl.primitiveValue(_self);
		return sl.slPromise(a.arrayBuffer());
		>
	}

	isBinaryLargeObject { :unused |
		true
	}

	isEmpty { :self |
		self.size = 0
	}

	size { :self |
		<primitive:
		const a = sl.primitiveValue(_self);
		return sl.slInteger(BigInt(a.size));
		>
	}

	slice { :self :start Integer :end Integer :contentType String |
		self.uncheckedSlice(start, end, contentType)
	}

	uncheckedSlice { :self :start :end :contentType |
		<primitive:
		const a = sl.primitiveValue(_self);
		const b = sl.primitiveValue(_start);
		const c = sl.primitiveValue(_end);
		const d = sl.primitiveValue(_contentType);
		return a.slice(Number(b), Number(c),	d);
		>
	}

	text { :self |
		<primitive:
		const a = sl.primitiveValue(_self);
		return sl.slPromise(a.text());
		>
	}

	type { :self |
		<primitive:
		const a = sl.primitiveValue(_self);
		return sl.slString(a.type);
		>
	}

}

+@Object {

	isBinaryLargeObject { :unused |
		false
	}

}

BinaryLargeObject! : [Object, Equal, BinaryLargeObject] {

}

+List {

	BinaryLargeObject { :self :options |
		<primitive:
		const a = sl.primitiveValue(_self);
		const b = sl.primitiveValue(_options);
		return new Blob(a, b); /* BinaryLargeObject */
		>
	}

}

+[ByteArray, Float64Array] {

	BinaryLargeObject { :self :options |
		BinaryLargeObject([self], options)
	}

	BinaryLargeObject { :self |
		BinaryLargeObject([self], Record())
	}

}
