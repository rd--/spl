@Json {

	encodeJson { :self |
		self.typeResponsibility('encodeJson')
	}

	isJson { :self |
		true
	}

	uncheckedEncodeJson { :self |
		<primitive:
		const p1 = _self;
		return JSON.stringify(
			p1,
			function(_key, value) {
				if (sl.isJsInteger(value)) {
					return JSON.rawJSON(value.toString())
				};
				if (sl.isJsSmallInteger(value)) {
					return JSON.rawJSON(value.toString() + '.0')
				};
				return value;
			}
		);
		>
	}

	uncheckedEncodeJson { :self :replacer :space |
		<primitive:
		const p1 = _self;
		const p2 = _replacer;
		const p3 = _space;
		return JSON.stringify(p1, p2, p3);
		>
	}

}
