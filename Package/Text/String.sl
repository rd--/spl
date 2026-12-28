/* Requires: Character Function Integer List */

String! : [Object, Copy, Store, Equal, Compare, Json, Do, At, Indices, Character] {

	[ByteArray, stringToByteArray, utf8ByteArray] { :self |
		<primitive:	/* String -> ByteArray */
		const p1 = _self;
		return new TextEncoder().encode(p1.normalize('NFC'));
		>
	}

	IdentitySet { :self |
		IdentitySet(self.characters)
	}

	[List, characters] { :self |
		self.collectInto!(identity/1, [])
	}

	[Set, stringToSet] { :self |
		IdentitySet(self.characters)
	}

	[String, identity] { :self |
		self
	}

	abbreviateTo { :self :anInteger |
		self.truncateTo(anInteger - 8L) ++ '... &etc'
	}

	abbreviatedPrintString { :self |
		self.contractTo(32L).printString
	}

	asBracketedComment { :self :open :close |
		(self.includesSubstring(open) | {
			self.includesSubstring(close)
		}).if {
			self.error('String>>asBracketedComment: includes comment brackets')
		} {
			[open, self, close].unwords
		}
	}

	asHaskellComment { :self |
		self.asBracketedComment('{-', '-}')
	}

	asMlComment { :self |
		self.asBracketedComment('(*', '*)')
	}

	asPliComment { :self |
		self.asBracketedComment('/*', '*/')
	}

	asciiByteArray { :self |
		let answer = self.utf8ByteArray;
		answer.allSatisfy(isAsciiCodePoint/1).if {
			answer
		} {
			self.error('String>>asciiByteArray: non-ascii character')
		}
	}

	asciiList { :self |
		self.asciiByteArray.List
	}

	asciiValue { :self |
		(self.size = 1L).if {
			self.asciiByteArray.first
		} {
			self.error('String>>asciiValue: not single character')
		}
	}

	assertIsCharacter { :self |
		(self.size = 1L).ifFalse {
			self.error('assertIsCharacter')
		}
	}

	assertIsString { :self |
		self
	}

	atAll { :self :indices |
		self.onCharacters { :c |
			c.atAll(indices)
		}
	}

	atIfAbsent { :self :index :ifAbsent/0 |
		/* Note: index is in Utf-16 code units, not characters */
		self.includesIndex(index).if {
			let codePoint = self.codePointAt(index);
			codePoint.ifNil {
				ifAbsent()
			} {
				codePoint.isUtf16SurrogateCodePoint.if {
					self.error('String>>at: code point is lone surrogate')
				} {
					codePoint.fromCodePoint
				}
			}
		} {
			ifAbsent()
		}
	}

	beginsWith { :self :aString |
		<primitive:	/* (String, String) -> Boolean */
		const p1 = _self;
		const p2 = _aString;
		if (sl.isJsString(p2)) {
			return p1.startsWith(p2);
		}
		>
		self.error('String>>beginsWith: non string operand', [aString])
	}

	beginsWithAny { :self :aCollection |
		aCollection.anySatisfy { :prefix |
			self.beginsWith(prefix)
		}
	}

	caesarCipher { :self :n |
		let c = [];
		self.asciiByteArray.do { :i |
			i.isBetween(97L, 122L).if {
				c.add!((i + n + 7L) % 26L + 97L)
			} {
				i.isBetween(65L, 90L).if {
					c.add!((i + n + 13L) % 26L + 65L)
				} {
					c.add!(i)
				}
			}
		};
		c.asciiString
	}

	capitalize { :self |
		<primitive:	/* (String) -> String */
		const p1 = _self;
		return p1[0.0].toUpperCase() + p1.slice(1.0);
		>
	}

	characterCounts { :self |
		self
		.characters
		.Multiset(==)
		.associations
		.sort!(isGreaterOrEqual/2, value/1)
	}

	characterCounts { :self :n |
		self
		.characters
		.partition(n, 1L)
		.collect(stringCatenate/1)
		.Multiset(==)
		.associations
		.sort!(isGreaterOrEqual/2, value/1)
	}

	characterList { :self |
		self.collectInto!(Character/1, [])
	}

	characterString { :self |
		self.isCharacter.if {
			self
		} {
			self.error('String>>characterString: not single character string')
		}
	}

	codePoint { :self |
		self.isCharacter.if {
			self.codePointAt(1L)
		} {
			self.error('String>>codePoint: not single character string')
		}
	}

	codePointAt { :self :index |
		<primitive:	/* (String, Integer) -> Integer */
		const p1 = _self;
		const p2 = _index;
		const zeroIndex = Number(p2) - 1.0;
		return BigInt(p1.codePointAt(zeroIndex));
		>
	}

	codePointCompare { :self :operand |
		operand.isString.if {
			uncheckedCodePointCompare(self, operand)
		} {
			self.error('String>>codePointCompare: non string operand', [operand])
		}
	}

	codePoints { :self |
		self.collectInto!(codePoint/1, [])
	}

	collectInto! { :self :aFunction/1 :aCollection |
		self.do { :each |
			aCollection.add!(aFunction(each))
		};
		aCollection
	}

	[compare, localeCompare] { :self :operand |
		operand.isString.if {
			self.uncheckedLocaleCompare(operand)
		} {
			self.error('compare: operand not string', [operand])
		}
	}

	[concatenation, ++] { :self :operand |
		operand.isString.if {
			self.uncheckedConcatenation(operand)
		} {
			self.error('concatenation: operand not string', [operand])
		}
	}

	contractTo { :self :smallSize |
		(self.size <= smallSize).if {
			self
		} {
			(smallSize < 5L).if {
				self.copyFromTo(1L, smallSize)
			} {
				let leftSize = smallSize - 2L // 2L;
				self.copyReplaceFromToWith(
					leftSize + 1L,
					self.size - (smallSize - leftSize - 3L),
					'...'
				)
			}
		}
	}

	copyFromTo { :self :start Integer :end Integer |
		self.includesIndex(start).ifFalse {
			self.error('copyFromTo: invalid start index', [start, end])
		};
		self.includesIndex(end).ifFalse {
			self.error('copyFromTo: invalid end index', [start, end])
		};
		(start > end).if {
			''
		} {
			self.uncheckedCopyFromTo(start, end)
		}
	}

	copyReplaceFromToWith { :self :start Integer :stop Integer :replacement String |
		[
			self.copyFromTo(1L, start - 1L),
			replacement,
			self.copyFromTo(stop + 1L, self.size)
		].stringCatenate
	}

	countCharacters { :self |
		let answer = 0L;
		self.do { :each |
			answer := answer + 1L
		};
		answer
	}

	countUtf16CodeUnits { :self |
		<primitive:	/* (String) -> Integer */
		const p1 = _self;
		return BigInt(p1.length);
		>
	}

	decapitalize { :self |
		<primitive:	/* (String) -> String */
		const p1 = _self;
		return p1[0.0].toLowerCase() + p1.slice(1.0);
		>
	}

	difference { :self :operand |
		self.characters.difference(
			operand.characters
		).stringCatenate
	}

	displayString { :self |
		self
	}

	do { :self :aFunction/1 |
		<primitive:	/* (String, Function) -> Nil */
		const p1 = _self;
		const p2 = _aFunction_1;
		for(const each of p1) {
			p2(each);
		};
		>
		nil
	}

	drop { :self :anInteger |
		(anInteger.abs >= self.size).if {
			''
		} {
			anInteger.isNegative.if {
				self.copyFromTo(1L, self.size + anInteger)
			} {
				self.copyFromTo(anInteger + 1L, self.size)
			}
		}
	}

	[dropFirst, allButFirst] { :self |
		self.allButFirst(1L)
	}

	[dropFirst, allButFirst] { :self :n |
		(n >= self.size).if {
			''
		} {
			self.copyFromTo(
				n + 1L,
				self.size
			)
		}
	}

	[dropLast, allButLast] { :self |
		self.allButLast(1L)
	}

	[dropLast, allButLast] { :self :n |
		let end = self.size - n;
		(end = 0L).if {
			''
		} {
			self.copyFromTo(1L, end)
		}
	}

	empty { :unused |
		''
	}

	[encodeJson, stringToJson] { :self |
		self.uncheckedEncodeJson
	}

	endsWith { :self :aString |
		<primitive:	/* (String, String) -> Boolean */
		const p1 = _self;
		const p2 = _aString;
		if (sl.isJsString(p1)) {
			return p1.endsWith(p2);
		}
		>
		self.error('String>>endsWith: non string operand', [aString])
	}

	equalIgnoringExtraWhitespace { :self :operand |
		self.characters.equalIgnoringExtraWhitespace(
			operand.characters,
			isSeparator/1
		)
	}

	expandTabs { :self :tabSize |
		let answer = [];
		let column = 0L;
		self.do { :c |
			c.isTab.if {
				(tabSize > 0).ifTrue {
					let spaces = tabSize - (column % tabSize);
					answer.add!(spaces.emptyString);
					column := column + spaces
				}
			} {
				let isEndOfLine = c.isLineFeed | {
					c.isCarriageReturn
				};
				answer.add!(c);
				column := isEndOfLine.if { 0 } { column + 1 }
			}
		};
		answer.stringJoin('')
	}

	findLastOccurrenceOfStringStartingAt { :self :subString :start |
		let last = self.findStringStartingAt(subString, start);
		(last = 0L).if {
			0L
		} {
			let answer = nil;
			{
				last > 0L
			}.whileTrue {
				answer := last;
				last := self.findStringStartingAt(subString, last + 1L)
			};
			answer
		}
	}

	findPreviousOccurrenceOfStringStartingAt { :self :subString :start |
		<primitive:	/* (String, String, Integer) -> Integer */
		const p1 = _self;
		const p2 = _subString;
		const p3 = _start;
		const zeroIndex = Number(p3) - 1.0;
		return BigInt(p1.lastIndexOf(p2, zeroIndex) + 1.0);
		>
	}

	findString { :self :aString |
		self.indexOfSubstring(aString)
	}

	findStringStartingAt { :self :aString :anInteger |
		self.indexOfSubstringStartingAt(
			aString,
			anInteger
		)
	}

	first { :self |
		self[1L]
	}

	first { :self :anInteger |
		self.copyFromTo(1L, anInteger)
	}

	firstBracketedComment { :self :open :close |
		self.firstBracketedCommentIfAbsent(open, close) {
			self.error('String>>firstBracketedComment: no comment found')
		}
	}

	firstBracketedCommentIfAbsent { :self :open :close :aFunction/0 |
		let start = self.findString(open);
		let end = self.findString(close);
		(
			start = 0L | {
				end = 0L
			}
		).if {
			aFunction()
		} {
			self.copyFromTo(start + open.size, end - 1L)
		}
	}

	firstHsComment { :self |
		self.firstHsCommentIfAbsent {
			self.error('String>>firstHsComment: no comment found')
		}
	}

	firstHsCommentIfAbsent { :self :aFunction/0 |
		self.firstBracketedCommentIfAbsent('{-', '-}', aFunction/0)
	}

	firstMlComment { :self |
		self.firstMlCommentIfAbsent {
			self.error('String>>firstMlComment: no comment found')
		}
	}

	firstMlCommentIfAbsent { :self :aFunction/0 |
		self.firstBracketedCommentIfAbsent('(*', '*)', aFunction/0)
	}

	firstPliComment { :self |
		self.firstPliCommentIfAbsent {
			self.error('String>>firstPliComment: no comment found')
		}
	}

	firstPliCommentIfAbsent { :self :aFunction/0 |
		self.firstBracketedCommentIfAbsent('/*', '*/', aFunction/0)
	}

	format { :self :arguments |
		let parts = self.splitOn('%');
		(arguments.size + 1L = parts.size).if {
			parts.riffle(
				arguments.collect(displayString/1)
			).stringCatenate
		} {
			self.error('format: incorrect number of arguments')
		}
	}

	fromRomanNumeral { :self |
		(self = 'N').if {
			0L
		} {
			let value = 0L;
			let v1 = 0L;
			let v2 = 0L;
			let letters = 'IVXLCDM'.asciiByteArray;
			self.asciiByteArray.reverseDo { :each |
				v1 := [1L, 5L, 10L, 50L, 100L, 500L, 1000L].at(letters.indexOf(each));
				(v1 >= v2).if {
					value := value + v1
				} {
					value := value - v1
				};
				v2 := v1
			};
			value
		}
	}

	hexString { :self |
		self.asciiByteArray.base16Encode
	}

	includesBy { :self :letter :aFunction/2 |
		self.characters.includesBy(letter.characterString, aFunction/2)
	}

	includesSubstring { :self :aString |
		<primitive:	/* (String, String) -> Boolean */
		const p1 = _self;
		const p2 = _aString;
		return p1.includes(p2);
		>
	}

	indefiniteArticle { :self |
		self.first.isVowel.if {
			'an'
		} {
			'a'
		}
	}

	indexOfSubstring { :self :aString |
		<primitive:	/* (String, String) -> Integer */
		const p1 = _self;
		const p2 = _aString;
		return BigInt(p1.indexOf(p2) + 1.0);
		>
	}

	indexOfSubstringStartingAt { :self :aString :anInteger |
		<primitive:	/* (String, String, Integer) -> Integer */
		const p1 = _self;
		const p2 = _aString;
		const p3 = _anInteger;
		const zeroIndex = Number(p3) - 1.0;
		return BigInt(p1.indexOf(p2, zeroIndex) + 1.0);
		>
	}

	indices { :self |
		1L.to(self.size)
	}

	indicesOf { :self :aString |
		aString.isString.if {
			let answer = [];
			let index = 1L;
			let end = self.size;
			{
				index.isBetween(1L, end)
			}.whileTrue {
				index := self.findStringStartingAt(aString, index);
				(index != 0L).ifTrue {
					answer.add!(index);
					index := index + 1L
				}
			};
			answer
		} {
			self.error('String>>indicesOf: not a string', [aString])
		}
	}

	isAllWhiteSpace { :self |
		<primitive:	/* String -> Boolean */
		const p1 = _self;
		return !/[^\t\n\r ]/.test(p1);
		>
	}

	isAscii { :self |
		self.utf8ByteArray.allSatisfy(isAsciiCodePoint/1)
	}

	isAscii { :self |
		self.utf8ByteArray.allSatisfy(isAsciiCodePoint/1)
	}

	isBitVector { :self |
		self.isEmpty | {
			self.isBitString
		}
	}

	isBlankLine { :self |
		self.isEmpty | {
			self.allSatisfy { :each |
				each.isSpace | {
					each.isTab
				}
			}
		}
	}

	isCharacter { :self |
		self.size = 1L | {
			self.size = 2L & {
				self.codePointAt(2).isUtf16SurrogateCodePoint
			}
		}
	}

	isEmpty { :self |
		self.size = 0L
	}

	[isEqual, =] { :self :anObject |
		isIdentical(self, anObject)
	}

	isImmediate { :unused |
		true
	}

	isImmediateTypeName { :self |
		['Nil', 'Boolean', 'Function', 'Float', 'Integer', 'String']
		.includes(self)
	}

	isInBasicMultilingualPlane { :self |
		self.countUtf16CodeUnits = self.countCharacters
	}

	isLiteral { :unused |
		true
	}

	isLowerCase { :self |
		<primitive:	/* String -> Boolean */
		const p1 = _self;
		return /^[a-z]+$/.test(p1);
		>
	}

	isNotEmpty { :self |
		self.isEmpty.not
	}

	isPalindrome { :self |
		self.characters.isPalindrome
	}

	isPrefixOf { :self :operand |
		operand.beginsWith(self)
	}

	isPrintableAscii { :self |
		self.utf8ByteArray.allSatisfy { :each |
			each.isBetween(32L, 126L)
		}
	}

	isPunctuation { :self |
		<primitive:	/* String -> Boolean */
		const p1 = _self;
		return /\p{Punctuation}/u.test(p1);
		>
	}

	isSameAs { :self :aString |
		(self = aString).if {
			true
		} {
			self.toLowerCase = aString.toLowerCase
		}
	}

	[isSimilar, ~] { :self :anObject |
		self.isCharacter.if {
			anObject.isCharacter & {
				self.codePoint == anObject.codePoint
			}
		} {
			self == anObject
		}
	}

	isUpperCase { :self |
		<primitive:	/* (String) -> Boolean */
		const p1 = _self;
		return /^[A-Z]+$/.test(p1);
		>
	}

	isWellFormed { :self |
		<primitive:	/* (String) -> Boolean */
		const p1 = _self;
		return p1.isWellFormed();
		>
	}

	last { :self |
		self[self.size]
	}

	last { :self :count |
		self.copyFromTo(self.size - count + 1L, self.size)
	}

	lastIndexOfSubstring { :self :aString |
		<primitive:	/* (String, String) -> Integer */
		const p1 = _self;
		const p2 = _aString;
		return BigInt(p1.lastIndexOf(p2) + 1.0);
		>
	}

	letterCounts { :self |
		self
		.characters
		.select(isLetter/1)
		.Multiset(==)
		.associations
		.sort!(isGreaterOrEqual/2, value/1)
	}

	letterCounts { :self :n |
		self
		.characters
		.select(isLetter/1)
		.partition(n, 1L)
		.collect(stringCatenate/1)
		.Multiset(==)
		.associations
		.sort!(isGreaterOrEqual/2, value/1)
	}

	letterNumber { :self :aString |
		aString.namedAlphabet.indexOf(
			self.toLowerCase
		)
	}

	lexicographicCompare { :self :operand |
		self.localeCompare(operand, 'en')
	}

	lexicographicallyLeastRotation { :self |
		self.characters.lexicographicallyLeastRotation.stringJoin
	}

	lineCount { :self |
		self.isEmpty.if {
			1L
		} {
			let answer = self.lineFeedCount + 1L;
			self.last.isLineFeed.ifTrue {
				answer := answer - 1L
			};
			answer
		}
	}

	lineFeedCount { :self |
		self.count(isLineFeed/1)
	}

	lines { :self |
		self.isEmpty.if {
			[]
		} {
			self.withoutTrailingLineFeed.splitOn('\n')
		}
	}

	localeCompare { :self :operand :locale |
		(
			operand.isString & {
				locale.isString
			}
		).if {
			self.uncheckedLocaleCompare(operand, locale)
		} {
			self.error(
				'localeCompare: non string operand or invalid locale',
				[operand, locale]
			)
		}
	}

	localeCompare { :locale |
		{ :self :operand |
			localeCompare(self, operand, locale)
		}
	}

	namedAlphabet { :self |
		self.caseOf(
			[
				'english' -> {
					[
						'a' 'b' 'c' 'd' 'e' 'f' 'g' 'h' 'i' 'j'
						'k' 'l' 'm' 'n' 'o' 'p' 'q' 'r' 's' 't'
						'u' 'v' 'w' 'x' 'y' 'z'
					]
				},
				'greek' -> {
					[
						'α' 'β' 'γ' 'δ' 'ε' 'ζ' 'η' 'θ' 'ι' 'κ'
						'λ' 'μ' 'ν' 'ξ' 'ο' 'π' 'ρ' 'σ' 'τ' 'υ'
						'φ' 'χ' 'ψ' 'ω'
					]
				}
			]
		) {
			self.error('String>>namedAlphabet: unknown alphabet')
		}
	}

	naturalCompare { :self :operand |
		operand.isString.if {
			uncheckedNaturalCompare(self, operand)
		} {
			self.error('String>>naturalCompare: non string operand', [operand])
		}
	}

	nonCopyingTake { :self :anInteger |
		(self.size <= anInteger).if {
			self
		} {
			self.copyFromTo(1L, anInteger)
		}
	}

	normalizeWhitespace { :self |
		<primitive:	/* String -> String */
		const p1 = _self;
		return p1.replace(/\s+/g, ' ').trim();
		>
	}

	nub { :self |
		let seen = Set([], ==);
		self.select { :each |
			seen.ifAbsentAdd!(each)
		}
	}

	nubSieve { :self |
		self.characters.nubSieve(==)
	}

	occurrencesOf { :self :aString |
		aString.isString.if {
			let index = 1L;
			let end = self.size;
			let tally = 0L;
			{
				index.isBetween(1L, end)
			}.whileTrue {
				index := self.findStringStartingAt(aString, index);
				(index != 0L).ifTrue {
					tally := tally + 1L;
					index := index + 1L
				}
			};
			tally
		} {
			self.error('String>>occurrencesOf: not a string', [aString])
		}
	}

	onCharacters { :self :aFunction/1 |
		self.characters.aFunction.stringCatenate
	}

	onCharactersList { :self :aFunction/1 |
		self.characters.aFunction.collect(stringCatenate/1)
	}

	onCodePoints { :self :aFunction/1 |
		self.codePoints.aFunction.fromCodePoints
	}

	padLeft { :self :aList :aString |
		<primitive:	/* (String, [Integer], String) -> String */
		const p1 = _self;
		const p2 = _aList;
		const p3 = _aString;
		return p1.padStart(Number(p2[0.0]), p3);
		>
	}

	padLeftAndRight { :self :anInteger :aString |
		let k = self.size;
		(k >= anInteger).if {
			self
		} {
			let i = anInteger - k;
			let j = (i // 2) + k;
			self.padLeft([j], aString).padRight([anInteger], aString)
		}
	}

	padRight { :self :aList :aString |
		<primitive:	/* (String, [Integer], String) -> String */
		const p1 = _self;
		const p2 = _aList;
		const p3 = _aString;
		return p1.padEnd(Number(p2[0.0]), p3);
		>
	}

	paragraphAtIndex { :self :index |
		self[index].isLineFeed.if {
			self.paragraphAtIndex(index - 1L)
		} {
			let beforeIndex = self.findPreviousOccurrenceOfStringStartingAt('\n\n', index - 1L);
			let afterIndex = self.findStringStartingAt('\n\n', index);
			let start = (beforeIndex < 1L).if { 1L } { beforeIndex + 2L };
			let end = (afterIndex < 1L).if { self.size } { afterIndex };
			self.copyFromTo(start, end)
		}
	}

	paragraphs { :self |
		<primitive:	/* (String) -> [String] */
		const p1 = _self;
		return p1.split('\n\n');
		>
	}

	parseIni { :self |
		<primitive:	/* (String) -> Record */
		const p1 = _self;
		return sl.parseIni(p1, 'String>>parseIni');
		>
	}

	parseJson { :self :elseClause/0 |
		<primitive:	/* (String, Function) -> Json */
		const p1 = _self;
		const p2 = _elseClause_0;
		let r = null;
		try {
			r = JSON.parse(
				p1,
				(_key, value, context) => {
					if (sl.isJsFloat(value)) {
						const text = context.source;
						const isFloat = (
							text.includes('.')
							|| text.toLowerCase().includes('e')
						);
						return isFloat ? value : BigInt(text);
					}
					return value;
				}
			);
		} catch (_unused) {
			return p2();
		};
		return r;
		>
	}

	parseJson { :self |
		self.parseJson {
			self.error('parseJson')
		}
	}

	partition { :self :n :d |
		let k = self.size;
		let p = [];
		let i = 1L;
		let j = n;
		{
			j <= k
		}.whileTrue {
			p.add!(self.copyFromTo(i, j));
			i := i + d;
			j := j + d
		};
		p
	}

	partition { :self :n |
		self.partition(n, n)
	}

	prefixes { :self |
		self.List.prefixes.collect(String/1)
	}

	[printLine, postLine] { :self |
		system.printLine(self)
	}

	pseudoSlotNameList { :self |
		['size']
	}

	removeDiacritics { :self |
		<primitive:	/* (String) -> String */
		const p1 = _self;
		return p1.normalize("NFKD").replace(/[\u0300-\u036f]/g, '');
		>
	}

	removePunctuation { :self |
		<primitive:	/* (String) -> String */
		const p1 = _self;
		return p1.replace(/\p{Punctuation}/gu, '');
		>
	}

	removeQuotationMarks { :self |
		<primitive:	/* (String) -> String */
		const p1 = _self;
		return p1.replace(/[\u0022\u0027]/gu, '');
		>
	}

	replaceApostropheWithRightSingleQuotationMark { :self |
		<primitive:	/* (String) -> String */
		const p1 = _self;
		return p1.replace("\u{27}", "\u{2019}");
		>
	}

	replaceString { :self :stringToFind String :stringToReplaceWith String |
		self.uncheckedReplaceString(stringToFind, stringToReplaceWith)
	}

	replaceStringAll { :self :stringToFind String :stringToReplaceWith String |
		self.uncheckedReplaceStringAll(stringToFind, stringToReplaceWith)
	}

	rotateLeft { :self :anInteger |
		let k = self.size;
		let n = anInteger % k;
		(n = 0L).if {
			self
		} {
			(n > 0L).if {
				self.allButFirst(n) ++ self.first(n)
			} {
				self.first(n) ++ self.allButFirst(n)
			}
		}
	}

	rotateRight { :self :anInteger |
		self.rotateLeft(anInteger.negate)
	}

	select { :self :aFunction/1 |
		let list = [];
		self.do { :each |
			aFunction(each).ifTrue {
				list.add!(each)
			}
		};
		list.stringCatenate
	}

	sentences { :self |
		<primitive:	/* (String) -> [String] */
		const p1 = _self;
		return sl.stringToSentences(p1);
		>
	}

	shallowCopy { :self |
		self
	}

	sortCharacterCode { :self :encoding |
		self.toCharacterCode(encoding).sort!.fromCharacterCode(encoding)
	}

	sortCharacters { :self |
		self.characters.sort!.stringJoin
	}

	sortCodePoints { :self |
		self.codePoints.sort!.fromCodePoints
	}

	splitOnLimitedTo { :self :aString :count |
		<primitive:	/* (String, String, Integer) -> [String] */
		const p1 = _self;
		const p2 = _aString;
		const p3 = _count;
		return p1.split(p2, Number(p3));
		>
	}

	storeString { :self |
		<primitive:	/* (String) -> String */
		const p1 = _self;
		return `'${p1}'`;
		>
	}

	stringInsert { :s1 :s2 :n |
		n.isNegative.ifTrue {
			n := s1.size + n + 2L
		};
		[
			s1.take(n - 1L),
			s2,
			s1.drop(n - 1L)
		].stringCatenate
	}

	[stringLength, size] { :self |
		self.countUtf16CodeUnits
	}

	[stringRepeat, repeat] { :s :n :m |
		let k = s.size;
		let q = m // k;
		let r = m \\ k;
		(
			[s].replicate(q) ++ [s.take(r)]
		).stringJoin
	}

	[stringRepeat, repeat] { :self :anInteger |
		<primitive:	/* (String, Integer) -> String */
		const p1 = _self;
		const p2 = _anInteger;
		return p1.repeat(Number(p2));
		>
		/* List(n, self).stringCatenate */
	}

	[stringReverse, reverse] { :self |
		self.onCharacters(reverse/1)
	}

	[stringSplit, splitOn] { :self :aString |
		<primitive:	/* (String, String) -> [String] */
		const p1 = _self;
		const p2 = _aString;
		return p1.split(p2);
		>
	}

	suffixes { :self |
		List(self).suffixes.collect(String/1)
	}

	[take, truncateTo] { :self :anInteger |
		self.copyFromTo(1L, anInteger.min(self.size))
	}

	takeDrop { :self :count |
		[self.take(count), self.drop(count)]
	}

	toCharacterCode { :self :encoding |
		encoding.caseOf(
			[
				'Ascii' -> { self.asciiList },
				'Utf8' -> { self.utf8List },
				'Utf16' -> { self.utf16List }
			]
		)
	}

	toLowerCase { :self |
		<primitive:	/* (String) -> String */
		const p1 = _self;
		return p1.toLowerCase();
		>
	}

	toUpperCase { :self |
		<primitive:	/* (String) -> String */
		const p1 = _self;
		return p1.toUpperCase();
		>
	}

	trim { :self |
		<primitive:	/* (String) -> String */
		const p1 = _self;
		return p1.trim();
		>
	}

	uncheckedAt { :self :index |
		self.codePointAt(index).fromCodePoint
	}

	uncheckedCodePointCompare { :self :operand |
		<primitive:	/* (String, String) -> Integer */
		const p1 = _self;
		const p2 = _operand;
		return (p1 === p2) ? 0n : ((p1 < p2) ? -1n : 1n);
		>
	}

	uncheckedConcatenation { :self :operand |
		<primitive:	/* (String, String) -> String */
		const p1 = _self;
		const p2 = _operand;
		return p1 + p2;
		>
	}

	uncheckedCopyFromTo { :self :start :end |
		<primitive:	/* (String, Integer, Integer) -> String */
		const p1 = _self;
		const p2 = _start;
		const p3 = _end;
		return p1.substring(Number(p2) - 1.0, Number(p3));
		>
	}

	uncheckedLocaleCompare { :self :operand |
		<primitive:	/* (String, String) -> Integer */
		const p1 = _self;
		const p2 = _operand;
		const n = p1.localeCompare(p2);
		return (n < 0.0) ? -1n : ((n === 0.0) ? 0n : 1n);
		>
	}

	uncheckedLocaleCompare { :self :operand :locale |
		<primitive:	/* (String, String, String) -> Integer */
		const p1 = _self;
		const p2 = _operand;
		const p3 = _locale;
		const n = p1.localeCompare(p2, p3);
		return (n < 0.0) ? -1n : ((n === 0.0) ? 0n : 1n);
		>
	}

	uncheckedNaturalCompare { :self :operand |
		<primitive:	/* (String, String) -> Integer */
		const p1 = _self;
		const p2 = _operand;
		const n = p1.localeCompare(p2, undefined, { numeric: true });
		return (n < 0.0) ? -1n : ((n === 0.0) ? 0n : 1n);
		>
	}

	uncheckedReplaceString { :self :stringToFind :stringToReplaceWith |
		<primitive:	/* (String, String, String) -> String */
		const p1 = _self;
		const p2 = _stringToFind;
		const p3 = _stringToReplaceWith;
		return p1.replace(p2, p3);
		>
	}

	uncheckedReplaceStringAll { :self :stringToFind :stringToReplaceWith |
		<primitive:	/* (String, String, String) -> String */
		const p1 = _self;
		const p2 = _stringToFind;
		const p3 = _stringToReplaceWith;
		return p1.replaceAll(p2, p3);
		>
	}

	uniqueString { :self |
		self ++ system.uniqueIdentifier.integerString
	}

	utf16CodePointAt { :self :index |
		<primitive:	/* (String, Integer) -> Integer */
		const p1 = _self;
		const p2 = _index;
		const zeroIndex = Number(p2) - 1.0;
		return BigInt(p1.charCodeAt(zeroIndex));
		>
	}

	utf16List { :self |
		let answer = [];
		1L.toDo(self.countUtf16CodeUnits) { :index |
			answer.add!(self.utf16CodePointAt(index))
		};
		answer
	}

	utf8List { :self |
		self.utf8ByteArray.List
	}

	whiteSpaceDelimitedWordAtIndex { :self :index |
		self.includesIndex(index).if {
			let previousSpaceIndex = self.findPreviousOccurrenceOfStringStartingAt(' ', index - 1L);
			let nextSpaceIndex = self.findStringStartingAt(' ', index);
			let begin = (previousSpaceIndex < 1L).if { 1L } { previousSpaceIndex + 1L };
			let end = (nextSpaceIndex < 1L).if { self.size } { nextSpaceIndex - 1L };
			(begin > end).if {
				''
			} {
				self.copyFromTo(begin, end)
			}
		} {
			self.error('whiteSpaceDelimitedWordAtIndex: invalid index')
		}
	}

	withBlanksTrimmed { :self |
		self.trim
	}

	withIndefiniteArticle { :self |
		[self.indefiniteArticle, self].unwords
	}

	withoutLeadingBlanks { :self |
		<primitive:	/* (String) -> String */
		const p1 = _self;
		return p1.trimStart();
		>
	}

	withoutQuoting { :self |
		(self.size < 2L).if {
			self
		} {
			let quote = self.first;
			(
				quote = self.last & {
					[34L, 39L, 96L].includes(quote.codePoint)
				}
			).if {
				self.copyFromTo(2L, self.size - 1L)
			} {
				self
			}
		}
	}

	withoutTrailingBlanks { :self |
		<primitive:	/* (String) -> String */
		const p1 = _self;
		return p1.trimEnd();
		>
	}

	withoutTrailingLineFeed { :self |
		self.isEmpty.if {
			self
		} {
			self.last.isLineFeed.if {
				self.allButLast
			} {
				self
			}
		}
	}

}

+@Object {

	[printLine, postLine] { :self |
		self.printString.printLine;
		self
	}

}

+[Float, Integer] {

	fromCharacterCode { :self :encoding |
		[self].fromCharacterCode(encoding)
	}

	fromCodePoint { :self |
		<primitive:	/* (Integer) -> String */
		const p1 = _self;
		return String.fromCodePoint(Number(p1));
		>
	}

	isAsciiCodePoint { :self |
		self.isBetween(0L, 127L)
	}

	isUtf16SurrogateCodePoint { :self |
		/* 0xD800 = 55296, 0xDfFF = 57343 */
		self.isBetween(55296L, 57343L)
	}

}

+Integer {

	[String, repeatCharacter] { :self :letter String |
		letter.assertIsCharacter;
		letter.repeat(self)
	}

	emptyString { :self |
		String(self, ' ')
	}

}

+List {

	[String, fromCharacters] { :self |
		self.atVectorOrElementwise { :each |
			each.do(assertIsCharacter/1);
			each.uncheckedStringIntercalate('')
		}
	}

	camelCase { :self |
		[self.first] ++ self.allButFirst.collect(capitalize/1)
	}

	capitalize { :self |
		self.collect(capitalize/1)
	}

	commaSeparated { :self |
		self.stringIntercalate(', ')
	}

	commaSeparatedString { :self |
		self.collect(
			displayString/1
		).uncheckedStringIntercalate(', ')
	}

	decapitalize { :self |
		self.collect(decapitalize/1)
	}

	deleteStopWords { :self |
		let stopWords = system.englishStopWords;
		self.reject { :each |
			stopWords.includes(each.toLowerCase)
		}
	}

	fromCharacterCode { :self :encoding |
		self.allSatisfy(isIntegerValuedNumber/1).if {
			encoding.caseOf(
				[
					'Ascii' -> { self.asciiString },
					'Utf8' -> { self.utf8String },
					'Utf16' -> { self.utf16String }
				]
			)
		} {
			self.collect { :each |
				each.fromCharacterCode(encoding)
			}
		}
	}

	fromCodePoints { :self |
		self.collect(fromCodePoint/1).stringJoin
	}

	isPrintableAscii { :self |
		self.collect(isPrintableAscii/1)
	}

	letterNumber { :self :aString |
		self.collect { :each |
			each.letterNumber(aString)
		}
	}

	pascalCase { :self |
		self.collect(capitalize/1)
	}

	removeDiacritics { :self |
		self.collect(removeDiacritics/1)
	}

	stringCatenate { :self |
		self.stringIntercalate('')
	}

	stringIntercalate { :self :aString |
		(
			self.allSatisfy(isString/1) & {
				aString.isString
			}
		).if {
			self.uncheckedStringIntercalate(aString)
		} {
			self.error('List>>stringIntercalate: non-string arguments', [aString])
		}
	}

	stringJoin { :self :aString |
		self
		.flatten
		.collect(
			displayString/1
		).uncheckedStringIntercalate(
			aString.displayString
		)
	}

	stringJoin { :self |
		self.stringJoin('')
	}

	stringLength { :self |
		self.collect(stringLength/1)
	}

	stringReverse { :self |
		self.collect(stringReverse/1)
	}

	toCharacterCode { :self :encoding |
		self.collect { :each |
			each.toCharacterCode(encoding)
		}
	}

	uncheckedStringIntercalate { :self :operand |
		<primitive:	/* ([String], String) -> String */
		const p1 = _self;
		const p2 = _operand;
		return p1.join(p2);
		>
	}

	unlines { :self |
		self.collect { :each |
			each ++ '\n'
		}.stringJoin
	}

	unparagraphs { :self |
		self.stringIntercalate('\n\n')
	}

	unwords { :self |
		self.stringIntercalate(' ')
	}

}

+Function {

	asciiStringBuilder { :self/1 |
		let c = [];
		self(c);
		c.asciiString
	}

	utf8StringBuilder { :self/1 |
		let c = [];
		self(c);
		c.utf8String
	}

}

+List {

	burrowsWheelerMatrix { :self |
		1L.toCollect(self.size) { :each |
			self.rotateLeft(each)
		}.lexicographicSort!
	}

	burrowsWheelerTransform { :self |
		self.burrowsWheelerMatrix.collect(last/1)
	}

	inverseBurrowWheelerTransform { :self :eot |
		let k = self.size;
		let table = List(k, []);
		k.timesRepeat {
			1L.toDo(k) { :i |
				table[i] := [self[i]] ++ table[i]
			};
			table.lexicographicSort!
		};
		table.detect { :each |
			each.last = eot
		}.copyFromTo(2L, k - 1L)
	}

}

+String {

	burrowsWheelerTransform { :self :delimiters |
		let [p, q] = delimiters;
		let c = [p] ++ self.characters ++ [q];
		c.burrowsWheelerTransform.stringJoin
	}

	inverseBurrowWheelerTransform { :self :eot |
		self
		.characters
		.inverseBurrowWheelerTransform(eot)
		.stringJoin
	}

}

+String {

	porterStemmer { :self |
		<primitive:	/* (String) -> String */
		const stringToStem = _self;
		/* https://github.com/words/stemmer */
		const step2list = {
			ational: 'ate',
			tional: 'tion',
			enci: 'ence',
			anci: 'ance',
			izer: 'ize',
			bli: 'ble',
			alli: 'al',
			entli: 'ent',
			eli: 'e',
			ousli: 'ous',
			ization: 'ize',
			ation: 'ate',
			ator: 'ate',
			alism: 'al',
			iveness: 'ive',
			fulness: 'ful',
			ousness: 'ous',
			aliti: 'al',
			iviti: 'ive',
			biliti: 'ble',
			logi: 'log'
		};
		const step3list = {
			icate: 'ic',
			ative: '',
			alize: 'al',
			iciti: 'ic',
			ical: 'ic',
			ful: '',
			ness: ''
		};
		const consonant = '[^aeiou]';
		const vowel = '[aeiouy]';
		const consonants = '(' + consonant + '[^aeiouy]*)';
		const vowels = '(' + vowel + '[aeiou]*)';
		const gt0 = new RegExp('^' + consonants + '?' + vowels + consonants);
		const eq1 = new RegExp(
			'^' + consonants + '?' + vowels + consonants + vowels + '?$'
		);
		const gt1 = new RegExp('^' + consonants + '?(' + vowels + consonants + '){2,}');
		const vowelInStem = new RegExp('^' + consonants + '?' + vowel);
		const consonantLike = new RegExp('^' + consonants + vowel + '[^aeiouwxy]$');
		const sfxLl = /ll$/;
		const sfxE = /^(.+?)e$/;
		const sfxY = /^(.+?)y$/;
		const sfxIon = /^(.+?(s|t))(ion)$/;
		const sfxEdOrIng = /^(.+?)(ed|ing)$/;
		const sfxAtOrBlOrIz = /(at|bl|iz)$/;
		const sfxEED = /^(.+?)eed$/;
		const sfxS = /^.+?[^s]s$/;
		const sfxSsesOrIes = /^.+?(ss|i)es$/;
		const sfxMultiConsonantLike = /([^aeiouylsz])\1$/;
		const step2 = /^(.+?)(ational|tional|enci|anci|izer|bli|alli|entli|eli|ousli|ization|ation|ator|alism|iveness|fulness|ousness|aliti|iviti|biliti|logi)$/;
		const step3 = /^(.+?)(icate|ative|alize|iciti|ical|ful|ness)$/;
		const step4 = /^(.+?)(al|ance|ence|er|ic|able|ible|ant|ement|ment|ent|ou|ism|ate|iti|ous|ive|ize)$/;
		let result = stringToStem.toLowerCase();
		if (result.length < 3) {
			return result;
		}
		let firstCharacterWasLowerCaseY = false;
		if (
			result.codePointAt(0) === 121
		) {
			firstCharacterWasLowerCaseY = true;
			result = 'Y' + result.slice(1);
		}
		if (sfxSsesOrIes.test(result)) {
			result = result.slice(0, -2);
		} else if (sfxS.test(result)) {
			result = result.slice(0, -1);
		}
		let match = null;
		if ((match = sfxEED.exec(result))) {
			if (gt0.test(match[1])) {
				result = result.slice(0, -1);
			}
		} else if ((match = sfxEdOrIng.exec(result)) && vowelInStem.test(match[1])) {
			result = match[1];
			if (sfxAtOrBlOrIz.test(result)) {
				result += 'e';
			} else if (sfxMultiConsonantLike.test(result)) {
				result = result.slice(0, -1);
			} else if (consonantLike.test(result)) {
				result += 'e';
			}
		}
		if ((match = sfxY.exec(result)) && vowelInStem.test(match[1])) {
			result = match[1] + 'i';
		}
		if ((match = step2.exec(result)) && gt0.test(match[1])) {
			result = match[1] + step2list[match[2]];
		}
		if ((match = step3.exec(result)) && gt0.test(match[1])) {
			result = match[1] + step3list[match[2]];
		}
		if ((match = step4.exec(result))) {
			if (gt1.test(match[1])) {
				result = match[1];
			}
		} else if ((match = sfxIon.exec(result)) && gt1.test(match[1])) {
			result = match[1];
		}
		if (
			(match = sfxE.exec(result)) &&
			(gt1.test(match[1]) || (eq1.test(match[1]) && !consonantLike.test(match[1])))
		) {
			result = match[1];
		}
		if (sfxLl.test(result) && gt1.test(result)) {
			result = result.slice(0, -1);
		}
		if (firstCharacterWasLowerCaseY) {
			result = 'y' + result.slice(1)
		}
		return result;
		>
	}

}

+List {

	porterStemmer { :self |
		self.collect(porterStemmer/1)
	}

}
