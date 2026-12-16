Request! : [Object] {

	url { :self |
		<primitive:	/* (Request) -> String */
		const p1 = _self;
		return p1.url;
		>
	}

}

+String {

	Request { :self |
		<primitive:	/* (String) -> Request */
		const p1 = _self;
		return new Request(p1);
		>
	}

}
