/* Requires: List Object */

@BinaryLargeObject {

	arrayBuffer { :self |
		<primitive:	/* (BinaryLargeObject) -> Promise<ArrayBuffer> */
		const p1 = _self;
		return p1.arrayBuffer();
		>
	}

	isBinaryLargeObject { :unused |
		true
	}

	isEmpty { :self |
		self.size = 0
	}

	size { :self |
		<primitive:	/* (BinaryLargeObject) -> Integer */
		const p1 = _self;
		return BigInt(p1.size);
		>
	}

	slice { :self :start Integer :end Integer :contentType String |
		self.uncheckedSlice(start, end, contentType)
	}

	text { :self |	/* (BinaryLargeObject) -> Promise<String> */
		<primitive:
		const p1 = _self;
		return p1.text();
		>
	}

	type { :self |
		<primitive:	/* (BinaryLargeObject) -> String */
		const p1 = _self;
		return p1.type;
		>
	}

	uncheckedSlice { :self :start :end :contentType |
		<primitive:
		const p1 = _self;
		const p2 = _start;
		const p3 = _end;
		const p4 = _contentType;
		return p1.slice(Number(p2), Number(p3), p4);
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
		const p1 = _self;
		const p2 = _options;
		return new Blob(p1, p2);
		>
	}

}
