Request! : [Object] {

	url { :self |
		<primitive:
		const a = sl.primitiveValue(_self);
		return sl.slString(a.url);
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
