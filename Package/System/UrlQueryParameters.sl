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

	at { :self :name |
		<primitive:
		return _self.get(_name);
		>
	}

	atAllEntries { :self :name |
		<primitive:
		return _self.getAll(_name);
		>
	}

	do { :self :aFunction/1 |
		self.keysAndValuesDo { :unusedKey :value |
			aFunction(value)
		}
	}

	includes { :self :name |
		<primitive:
		return _self.has(_name);
		>
	}

	[indices, keys] { :self |
		<primitive:
		const answer = [];
		for(const key of _self.keys()) {
			answer.push(key);
		}
		return answer;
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
		_self.forEach(
			function(value, key, _myself) {
				_aFunction_2(key, value);
			}
		);
		>
		nil
	}

	put! { :self :name :value |
		<primitive:
		return _self.set(_name, _value);
		>
	}

	queryString { :self |
		<primitive:
		return _self.toString();
		>
	}

	removeKey! { :self :name |
		<primitive:
		_self.delete(_name);
		>
		nil
	}

	size { :self :name |
		<primitive:
		return sl.jsFloatToInteger(
			_self.size
		);
		>
	}

	sort! { :self |
		<primitive:
		_self.sort();
		return null;
		>
	}

	uncheckedAppend { :self :name :value |
		<primitive:
		return _self.append(_name, _value);
		>
	}

	values { :self |
		<primitive:
		const answer = [];
		for(const value of _self.values()) {
			answer.push(value);
		}
		return answer;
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
