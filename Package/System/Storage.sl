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
		<primitive:	/* (Storage) -> String[] */
		const p1 = _self;
		const r = [];
		for(let index = 0; index < p1.length; index++) {
			r.push(p1.key(index));
		};
		return r;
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
		<primitive:	/* (Storage) -> Nil */
		const p1 = _self;
		p1.clear();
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
			self.uncheckedRemoveKey!(key)
		} {
			aFunction()
		}
	}

	size { :self |
		<primitive:	/* (Storage) -> Integer */
		const p1 = _self;
		return BigInt(p1.length);
		>
	}

	uncheckedAt { :self :key |
		<primitive:	/* (Storage, String) -> String */
		const p1 = _self;
		const p2 = _key;
		return p1.getItem(p2);
		>
	}

	uncheckedPut! { :self :key :value |
		<primitive:	/* (Storage, String, String) -> String */
		const p1 = _self;
		const p2 = _key;
		const p3 = _value;
		p1.setItem(p2, p3);
		>
		value
	}

	uncheckedRemoveKey! { :self :key |
		<primitive:	/* (Storage, String) -> String */
		const p1 = _self;
		const p2 = _key;
		const r = p1.getItem(p2);
		p1.removeItem(p2);
		return r;
		>
	}

}
