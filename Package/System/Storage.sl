Storage! : [Object, Collection, Dictionary] {

	at { :self :key |
		key.assertIsString;
		self.assertIsValidKey(key);
		self.uncheckedAt(key)
	}

	includesKey { :self :key |
		self.keys.includes(key)
	}

	[indices, keys] { :self |
		<primitive:
		const answer = [];
		for(let index = 0; index < _self.length; index++) {
			answer.push(_self.key(index));
		};
		return answer;
		>
	}

	[isEqual, =] { :self :anObject |
		isIdentical(self, anObject)
	}

	put! { :self :key :value |
		key.assertIsString;
		value.assertIsString;
		self.uncheckedPut!(key, value)
	}

	removeAll! { :self |
		<primitive:
		_self.clear();
		>
		nil
	}

	removeKey! { :self :key |
		self.removeKeyIfAbsent!(key) {
			self.error('removeKey!: invalid key')
		}
	}

	removeKeyIfAbsent! { :self :key :aFunction/0 |
		self.includesKey(key).if {
			self.uncheckedRemoveKey(key)
		} {
			aFunction()
		}
	}

	size { :self |
		<primitive:
		return sl.jsFloatToInteger(
			_self.length
		);
		>
	}

	uncheckedAt { :self :key |
		<primitive:
		return _self.getItem(_key);
		>
	}

	uncheckedPut! { :self :key :value |
		<primitive:
		_self.setItem(_key, _value);
		>
		value
	}

	uncheckedRemoveKey { :self :key |
		<primitive:
		const answer = _self.getItem(_key);
		_self.removeItem(_key);
		return answer;
		>
	}

}
