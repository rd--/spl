/* Requires: BinaryLargeObject ByteArray Float64Array Sequence */

File! : [Object, BinaryLargeObject] {

	lastModified { :self |
		<primitive:	/* (File) -> Float */
		const p1 = _self;
		return p1.lastModified;
		>
	}

	name { :self |
		<primitive:	/* (File) -> String */
		const p1 = _self;
		return p1.name;
		>
	}

}

+List {

	File { :fileBits :fileName :options |
		<primitive:
		const p1 = _fileBits;
		const p2 = _fileName;
		const p3 = _options;
		return new File(p1, p2, p3);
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
