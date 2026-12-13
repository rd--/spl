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
		<primitive:
		const a = sl.primitiveValue(_self);
		const b = sl.primitiveValue(_key);
		return _String(a.get(b));
		>
	}

	atAllEntries { :self :keyList |
		<primitive:
		const a = sl.primitiveValue(_self);
		const b = sl.primitiveValue(_keyList);
		return sl.stringList(a.getAll(b));
		>
	}

	do { :self :aFunction/1 |
		self.keysAndValuesDo { :unusedKey :value |
			aFunction(value)
		}
	}

	includes { :self :key |
		<primitive:
		const a = sl.primitiveValue(_self);
		const b = sl.primitiveValue(_key);
		return _Boolean(a.has(b));
		>
	}

	[indices, keys] { :self |
		<primitive:
		const a = sl.primitiveValue(_self);
		const r = [];
		for(const key of a.keys()) {
			r.push(_String(key));
		}
		return _List(r);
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
		<primitive:
		const a = sl.primitiveValue(_self);
		const b = sl.primitiveValue(_aFunction_2);
		a.forEach((value, key, _myself) => b(_String(key), _String(value)));
		>
		nil
	}

	put! { :self :key :value |
		<primitive:
		const a = sl.primitiveValue(_self);
		const b = sl.primitiveValue(_key);
		const c = sl.primitiveValue(_value);
		a.set(b, c);
		>
		value
	}

	queryString { :self |
		<primitive:
		const a = sl.primitiveValue(_self);
		return _String(a.toString());
		>
	}

	removeKey! { :self :key |
		<primitive:
		const a = sl.primitiveValue(_self);
		const b = sl.primitiveValue(_key);
		a.delete(b);
		>
		nil
	}

	size { :self |
		<primitive:
		const a = sl.primitiveValue(_self);
		return _Integer(BigInt(a.size));
		>
	}

	sort! { :self |
		<primitive:
		const a = sl.primitiveValue(_self);
		a.sort();
		>
		nil
	}

	uncheckedAppend { :self :key :value |
		<primitive:
		const a = sl.primitiveValue(_self);
		const b = sl.primitiveValue(_key);
		const c = sl.primitiveValue(_value);
		a.append(b, c);
		>
		value
	}

	values { :self |
		<primitive:
		const a = sl.primitiveValue(_self);
		const r = [];
		for(const value of a.values()) {
			r.push(_String(value));
		}
		return _List(r);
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
