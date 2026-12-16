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
		<primitive:	/* (RegularExpression) -> String */
		const p1 = _self;
		return p1.flags;
		>
	}

	hasIndices { :self |
		<primitive:	/* (RegularExpression) -> Boolean */
		const p1 = _self;
		return p1.hasIndices;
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
		<primitive:	/* (RegularExpression) -> Boolean */
		const p1 = _self;
		return p1.global;
		>
	}

	isRegularExpression { :unused |
		true
	}

	lastIndex { :self |
		<primitive:	/* (RegularExpression) -> Integer */
		const p1 = _self;
		return BigInt(p1.lastIndex);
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
		<primitive:	/* (RegularExpression) -> String */
		const p1 = _self;
		return p1.source;
		>
	}

	split { :self :aString |
		aString.assertIsString;
		self.uncheckedSplit(aString)
	}

	storeString { :self |
		<primitive:	/* (RegularExpression) -> String */
		const p1 = _self;
		return `RegularExpression('${p1.source}', '${p1.flags}')`;
		>
	}

	stringLiteral { :self |
		<primitive:	/* (RegularExpression) -> String */
		const p1 = _self;
		return p1.toString();
		>
	}

	uncheckedExec { :self :aString |
		<primitive:	/* (RegularExpression) -> Record */
		const p1 = _self;
		const p2 = _aString;
		const r = p1.exec(p2);
		return {
			match: (r ? r[0] : null)
		};
		>
	}

	uncheckedExecIndices { :self :aString |
		<primitive:	/* (RegularExpression) -> Record */
		const p1 = _self;
		const p2 = _aString;
		const r = p1.exec(p2);
		return {
			match: (
				r
				? r[0]
				: null
			),
			indices: (
				r
				? [
					BigInt(r.indices[0.0][0.0] + 1.0),
					BigInt(r.indices[0.0][1.0])
				]
				: null
			)
		};
		>
	}

	uncheckedMatchAll { :self :aString |
		<primitive:	/* (RegularExpression) -> String[] */
		const p1 = _self;
		const p2 = _aString;
		return [...p2.matchAll(p1)].map(
			function(each) {
				return each[0]
			}
		);
		>
	}

	uncheckedReplaceAllWith { :self :aString :replacementString |
		<primitive:	/* (RegularExpression, String, String) -> String */
		const p1 = _self;
		const p2 = _aString;
		const p3 = _replacementString;
		return p2.replaceAll(p1, p3);
		>
	}

	uncheckedReplaceWith { :self :aString :replacementString |
		<primitive:	/* (RegularExpression, String, String) -> String */
		const p1 = _self;
		const p2 = _aString;
		const p3 = _replacementString;
		return p2.replace(p1, p3);
		>
	}

	uncheckedSearch { :self :aString |
		<primitive:	/* (RegularExpression, String) -> Boolean */
		const p1 = _self;
		const p2 = _aString;
		return p1.test(p2);
		>
	}

	uncheckedSplit { :self :aString |
		<primitive:	/* (RegularExpression, String) -> String[] */
		const p1 = _self;
		const p2 = _aString;
		return p2.split(p1);
		>
	}

}

+String {

	RegularExpression { :self :flags |
		<primitive:	/* (String, String) -> RegularExpression */
		const p1 = _self;
		const p2 = _flags;
		return new RegExp(p1, p2);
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
		<primitive:	/* (String) -> String */
		const p1 = _self;
		return RegExp.escape(p1);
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
		<primitive:	/* (String, Record) -> String */
		const p1 = _self;
		const p2 = _aRecord;
		const a = Object.keys(p2).map((x) => RegExp.escape(x));
		const b = new RegExp(a.join('|'), 'g');
		return p1.replace(
			b,
			function(matched) {
				return p2[matched];
			}
		);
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
