/* Requires: BinaryLargeObject ByteArray Float64Array Sequence */

File! : [Object, BinaryLargeObject] {

	lastModified { :self |
		<primitive:
		const a = sl.primitiveValue(_self);
		return sl.slFloat(a.lastModified);
		>
	}

	name { :self |
		<primitive:
		const a = sl.primitiveValue(_self);
		return sl.slString(a.name);
		>
	}

}

+List {

	File { :fileBits :fileName :options |
		<primitive:
		const a = sl.primitiveValue(_fileBits);
		const b = sl.primitiveValue(_fileName);
		const c = sl.primitiveValue(_options);
		return new File(a, b, c); /* File */
		>
	}

}

+[BinaryLargeObject, ByteArray, Float64Array] {

	File { :self :fileName :options |
		File([self], fileName, options)
	}

}

+[List, BinaryLargeObject, ByteArray, Float64Array] {

	File { :fileBits :fileName |
		File(fileBits, fileName, Record())
	}

}
