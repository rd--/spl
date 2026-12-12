Request! : [Object] {

	url { :self |
		<primitive:
		const a = sl.primitiveValue(_self);
		return _String(a.url);
		>
	}

}

+String {

	Request { :self |
		<primitive:
		const a = sl.primitiveValue(_self);
		return new Request(a); /* Request */
		>
	}

}
