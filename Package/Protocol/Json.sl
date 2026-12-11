@Json {

	encodeJson { :self |
		self.typeResponsibility('encodeJson')
	}

	isJson { :self |
		true
	}

	uncheckedEncodeJson { :self |
		<primitive:
		const a = sl.primitiveValue(_self);
		const r = JSON.stringify(
			a,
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
		return sl.string(r);
		>
	}

	uncheckedEncodeJson { :self :replacer :space |
		<primitive:
		const a = sl.primitiveValue(_self);
		const b = sl.primitiveValue(_replacer);
		const c = sl.primitiveValue(_space);
		return sl.string(JSON.stringify(a, b, c));
		>
	}

}
