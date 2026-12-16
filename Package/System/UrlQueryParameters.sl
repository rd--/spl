@UrlQueryParameters {

	UrlQueryParameters { :self |
		self.typeResponsibility('UrlQueryParameters')
	}

}

URLSearchParams! : [Object, Do, UrlQueryParameters] {

	UrlQueryParameters { :self |
		self
	}

	add! { :self :anAssociation |
		self.uncheckedAppend(
			anAssociation.key,
			anAssociation.value
		)
	}

	associations { :self |
		let answer = [];
		self.keysAndValuesDo { :key :value |
			answer.add!(key -> value)
		};
		answer
	}

	at { :self :key |
		<primitive:	/* (UrlQueryParameters, String) -> String */
		const p1 = _self;
		const p2 = _key;
		return p1.get(p2);
		>
	}

	atAllEntries { :self :keyList |
		<primitive:	/* (UrlQueryParameters, String[]) -> String[] */
		const p1 = _self;
		const p2 = _keyList;
		return p1.getAll(p2);
		>
	}

	do { :self :aFunction/1 |
		self.keysAndValuesDo { :unusedKey :value |
			aFunction(value)
		}
	}

	includes { :self :key |
		<primitive:	/* (UrlQueryParameters, String) -> Boolean */
		const p1 = _self;
		const p2 = _key;
		return p1.has(p2);
		>
	}

	[indices, keys] { :self |
		<primitive:	/* (UrlQueryParameters) -> String[] */
		const p1 = _self;
		const r = [];
		for(const key of p1.keys()) {
			r.push(key);
		}
		return r;
		>
	}

	[isEqual, =] { :self :anObject |
		anObject.isUrlQueryParameters & {
			isEqualOn(self, anObject, queryString/1)
		}
	}

	isUrlQueryParameters { :self |
		true
	}

	keysAndValuesDo { :self :aFunction/2 |
		<primitive:	/* (UrlQueryParameters, Function) -> Nil */
		const p1 = _self;
		const p2 = _aFunction_2;
		p1.forEach((value, key, _myself) => p2(key, value));
		>
		nil
	}

	put! { :self :key :value |
		<primitive:
		const p1 = _self;
		const p2 = _key;
		const p3 = _value;
		p1.set(p2, p3);
		>
		value
	}

	queryString { :self |
		<primitive:	/* (UrlQueryParameters) -> String */
		const p1 = _self;
		return p1.toString();
		>
	}

	removeKey! { :self :key |
		<primitive:
		const p1 = _self;
		const p2 = _key;
		p1.delete(p2);
		>
		nil
	}

	size { :self |
		<primitive:	/* (UrlQueryParameters) -> Integer */
		const p1 = _self;
		return BigInt(p1.size);
		>
	}

	sort! { :self |
		<primitive:
		const p1 = _self;
		p1.sort();
		>
		nil
	}

	uncheckedAppend { :self :key :value |
		<primitive:
		const p1 = _self;
		const p2 = _key;
		const p3 = _value;
		p1.append(p2, p3);
		>
		value
	}

	values { :self |
		<primitive:	/* (UrlQueryParameters) -> String[] */
		const p1 = _self;
		const r = [];
		for(const value of p1.values()) {
			r.push(value);
		}
		return r;
		>
	}

}

+@Object {

	isUrlQueryParameters { :self |
		false
	}

}

+String {

	UrlQueryParameters { :self |
		<primitive:
		return new URLSearchParams(_self);
		>
	}

}

+Record {

	UrlQueryParameters { :self |
		<primitive:
		return new URLSearchParams(_self);
		>
	}

}
