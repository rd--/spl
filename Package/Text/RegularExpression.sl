RegExp! : [Object, Store, Equal] {

	[RegularExpression, identity] { :self |
		self
	}

	exec { :self :aString |
		aString.assertIsString;
		self.uncheckedExec(aString)
	}

	execIndices { :self :aString |
		aString.assertIsString;
		self.uncheckedExecIndices(aString)
	}

	flags { :self |
		<primitive:
		const a = sl.primitiveValue(_self);
		return sl.slString(a.flags);
		>
	}

	hasIndices { :self |
		<primitive:
		const a = sl.primitiveValue(_self);
		return sl.slBoolean(a.hasIndices);
		>
	}

	isEqualBy { :self :anObject :aFunction/2 |
		anObject.isRegularExpression & {
			aFunction(self.source, anObject.source) & {
				aFunction(self.flags, anObject.flags)
			}
		}
	}

	isGlobal { :self |
		<primitive:
		const a = sl.primitiveValue(_self);
		return sl.slBoolean(a.global);
		>
	}

	isRegularExpression { :unused |
		true
	}

	lastIndex { :self |
		<primitive:
		const a = sl.primitiveValue(_self);
		return sl.slInteger(BigInt(a.lastIndex));
		>
	}

	match { :self :aString |
		self.exec(aString)['match']
	}

	matchAll { :self :aString |
		aString.assertIsString;
		self.uncheckedMatchAll(aString)
	}

	matchesString { :self :aString |
		self.match(aString) = aString
	}

	pseudoSlotNameList { :self |
		['flags', 'isGlobal', 'hasIndices', 'source']
	}

	replaceAllModifying { :self :aString :aFunction/1 |
		aString.assertIsString;
		self.uncheckedReplaceAllWith(aString) { :match :offset :string |
			aFunction(match)
		}
	}

	replaceAllWith { :self :aString :replacementString |
		aString.assertIsString;
		replacementString.assertIsString;
		self.uncheckedReplaceAllWith(aString, replacementString)
	}

	replaceModifying { :self :aString :aFunction/1 |
		aString.assertIsString;
		self.uncheckedReplaceWith(aString) { :match :offset :string |
			aFunction(match)
		}
	}

	replaceWith { :self :aString :replacementString |
		aString.assertIsString;
		replacementString.assertIsString;
		self.uncheckedReplaceWith(aString, replacementString)
	}

	search { :self :aString |
		aString.assertIsString;
		self.uncheckedSearch(aString)
	}

	source { :self |
		<primitive:
		const a = sl.primitiveValue(_self);
		return sl.slString(a.source);
		>
	}

	split { :self :aString |
		aString.assertIsString;
		self.uncheckedSplit(aString)
	}

	storeString { :self |
		<primitive:
		const a = sl.primitiveValue(_self);
		const r = `RegularExpression('${a.source}', '${a.flags}')`;
		return sl.slString(r);
		>
	}

	stringLiteral { :self |
		<primitive:
		const a = sl.primitiveValue(_self);
		return sl.slString(a.toString());
		>
	}

	uncheckedExec { :self :aString |
		<primitive:
		const a = sl.primitiveValue(_self);
		const b = sl.primitiveValue(_aString);
		const c = a.exec(b);
		const r = {
			match: (c ? sl.slString(c[0]) : sl.slNil)
		};
		return sl.slRecord(r);
		>
	}

	uncheckedExecIndices { :self :aString |
		<primitive:
		const a = sl.primitiveValue(_self);
		const b = sl.primitiveValue(_aString);
		const c = a.exec(b);
		const r = {
			match: (
				c
				? sl.slString(c[0])
				: sl.slNil
			),
			indices: (
				c
				? sl.slIntegerList(
					[
						BigInt(c.indices[0.0][0.0] + 1.0),
						BigInt(c.indices[0.0][1.0])
					]
				)
				: sl.slNil
			)
		};
		return sl.slRecord(r);
		>
	}

	uncheckedMatchAll { :self :aString |
		<primitive:
		const a = sl.primitiveValue(_self);
		const b = sl.primitiveValue(_aString);
		const r = [...b.matchAll(a)].map(
			function(each) {
				return each[0]
			}
		);
		return sl.slStringList(r);
		>
	}

	uncheckedReplaceAllWith { :self :aString :replacementString |
		<primitive:
		const a = sl.primitiveValue(_self);
		const b = sl.primitiveValue(_aString);
		const c = sl.primitiveValue(_replacementString);
		return sl.slString(b.replaceAll(a, c));
		>
	}

	uncheckedReplaceWith { :self :aString :replacementString |
		<primitive:
		const a = sl.primitiveValue(_self);
		const b = sl.primitiveValue(_aString);
		const c = sl.primitiveValue(_replacementString);
		return sl.slString(b.replace(a, c));
		>
	}

	uncheckedSearch { :self :aString |
		<primitive:
		const a = sl.primitiveValue(_self);
		const b = sl.primitiveValue(_aString);
		return sl.slBoolean(a.test(b));
		>
	}

	uncheckedSplit { :self :aString |
		<primitive:
		const a = sl.primitiveValue(_self);
		const b = sl.primitiveValue(_aString);
		return sl.slStringList(b.split(a));
		>
	}

}

+String {

	RegularExpression { :self :flags |
		<primitive:
		const a = sl.primitiveValue(_self);
		const b = sl.primitiveValue(_flags);
		return new RegExp(a, b); /* RegularExpression */
		>
	}

	RegularExpression { :self |
		self.RegularExpression('d')
	}

	allRegularExpressionMatches { :self :regexp |
		RegularExpression(regexp).matchAll(self)
	}

	camelCaseToWords { :self |
		self.replaceRegularExpression(
			RegularExpression('([A-Z])', 'g'),
			' $1'
		)
	}

	escapeForRegularExpression { :self |
		<primitive:
		const a = sl.primitiveValue(_self);
		return RegExp.escape(a);
		>
	}

	isAllDigits { :self |
		self.isEmpty | {
			self.matchesRegularExpression('^[0-9]+$')
		}
	}

	isBase16String { :self |
		self.matchesRegularExpression('^[0-9A-F]+$')
	}

	isBase64String { :self |
		self.matchesRegularExpression('^[0-9A-Za-z+/]+$')
	}

	isBitString { :self |
		self.matchesRegularExpression('^[01]+$')
	}

	isDecimalIntegerString { :self |
		self.matchesRegularExpression('^[-+]?[0-9]+$')
	}

	isDecimalNumeralString { :self |
		self.matchesRegularExpression('^[-+]?[0-9]+([.][0-9]+)?$')
	}

	isFloatString { :self |
		self.matchesRegularExpression('^[-+]?[0-9]+([.][0-9]+)?([eE][+-]?[0-9]+)?$')
	}

	isScientificNotationString { :self |
		self.matchesRegularExpression('^[-+]?[0-9]+([.][0-9]+)?[eE][+-]?[0-9]+$')
	}

	isUnsignedDecimalIntegerString { :self |
		self.matchesRegularExpression('^[0-9]+$')
	}

	matchRegularExpression { :self :regexp |
		RegularExpression(regexp).match(self)
	}

	matchesRegularExpression { :self :regexp |
		RegularExpression(regexp).matchesString(self)
	}

	pascalCaseToWords { :self |
		self.camelCaseToWords.allButFirst
	}

	replaceAllRegularExpression { :self :regExpToFind :stringToReplaceWith |
		RegularExpression(regExpToFind).replaceAllWith(self, stringToReplaceWith)
	}

	replaceMultipleStrings { :self :aRecord |
		<primitive:
		const a = sl.primitiveValue(_self);
		const b = sl.primitiveValue(_aRecord);
		const c = Object.keys(b).map((x) => RegExp.escape(x));
		const d = new RegExp(c.join('|'), 'g');
		const r = a.replace(
			d,
			function(matched) {
				return b[matched];
			}
		);
		return sl.slString(r);
		>
	}

	replaceRegularExpression { :self :regExpToFind :stringToReplaceWith |
		RegularExpression(regExpToFind).replaceWith(self, stringToReplaceWith)
	}

	searchRegularExpression { :self :regexp |
		RegularExpression(regexp).search(self)
	}

	stringDelete { :self :operand |
		self.stringReplace(operand -> '')
	}

	stringReplace { :s :r |
		r.isList.if {
			s.replaceMultipleStrings(r.Record)
		} {
			let a = r.key;
			let b = r.value;
			a.isString.if {
				s.replaceStringAll(r.key, r.value)
			} {
				a.isRegularExpression.if {
					a.replaceAllWith(s, b)
				} {
					s.error('String>>stringReplace')
				}
			}
		}
	}

	stringSplitRegularExpression { :self :regexp |
		RegularExpression(regexp).split(self)
	}

	wordAtIndex { :self :index |
		self.includesIndex(index).if {
			let before = (index = 1).if {
				''
			} {
				self
				.copyFromTo(1, index - 1)
				.matchRegularExpression('[a-zA-Z0-9-_]+$')
				.ifNil { '' }
			};
			let after = (
				self
				.copyFromTo(index, self.size)
				.matchRegularExpression('^[a-zA-Z0-9-_]+')
				.ifNil { '' }
			);
			before ++ after
		} {
			self.error('wordAtIndex: invalid index')
		}
	}

	wordCount { :self |
		self.words.size
	}

	wordCounts { :self |
		Multiset(self.words, ==).sortedCounts.collect { :each |
			each.value -> each.key
		}
	}

	words { :self |
		let trimmed = self.trim;
		trimmed.isEmpty.if {
			[]
		} {
			trimmed.stringSplitRegularExpression('\\s+')
		}
	}

	wordsBy { :self :separators |
		self.stringSplitRegularExpression(
			separators.characters.stringIntercalate('|')
		).reject(isEmpty/1)
	}

}

+List {

	stringReplace { :s :r |
		s.collect { :each |
			each.stringReplace(r)
		}
	}

}
