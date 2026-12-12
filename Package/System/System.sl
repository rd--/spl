System! : [Object, Cache, RandomNumberGenerator] {

	absoluteTime { :unused |
		<primitive:
		return sl.slFloat(Date.now() / 1000.0);
		>
	}

	absoluteTimeInMilliseconds { :unused |
		<primitive:
		return sl.slFloat(Date.now());
		>
	}

	byteOrdering { :self |
		self.isLittleEndian.if {
			-1L
		} {
			1L
		}
	}

	cache { :self |
		<primitive:
		const a = sl.primitiveValue(_self);
		return sl.slMap(a.cache);
		>
	}

	caches { :self |
		<primitive:
		const a = sl.primitiveValue(_self);
		return a.window.caches; /* CacheStorage */
		>
	}

	consoleClear { :unused |
		<primitive:
		console.clear;
		>
		nil
	}

	consoleError { :unused :message |
		<primitive:
		const b = sl.primitiveValue(_message);
		console.error(b);
		>
		nil
	}

	consoleNotification { :unused :message |
		<primitive:
		const b = sl.primitiveValue(_message);
		console.log(b);
		>
		nil
	}

	consoleWarning { :unused :message |
		<primitive:
		const b = sl.primitiveValue(_message);
		console.warn(b);
		>
		nil
	}

	evaluate { :self :aString |
		self.evaluateNotifying(aString) { :err |
			self.consoleError(err)
		}
	}

	evaluateNotifying { :self :aString :aFunction/1 |
		{
			self.evaluateOrSignalError(aString)
		}.ifError { :err |
			aFunction(err)
		}
	}

	evaluateOrSignalError { :unused :aString |
		<primitive:
		const b = sl.primitiveValue(_aString);
		return sl.evaluateForSignalling('*Interactive*', b);
		>
	}

	floatEpsilon { :unused |
		<primitive:
		return sl.slFloat(Number.EPSILON);
		>
	}

	floatMax { :unused |
		<primitive:
		return sl.slFloat(Number.MAX_VALUE);
		>
	}

	floatMin { :unused |
		<primitive:
		return sl.slFloat(Number.MIN_VALUE);
		>
	}

	homeDirectory { :self |
		self.environmentVariable('HOME').ifNil {
			self.error('homeDirectory: not set')
		}
	}

	hostNextRandomFloat { :unused |
		<primitive:
		return sl.slFloat(Math.random());
		>
	}

	isBigEndian { :unused |
		1.0.unsigned32BitWordList[1] = 16b3FF00000
	}

	[isEqual, =] { :self :anObject |
		isIdentical(self, anObject)
	}

	isLittleEndian { :self |
		self.isBigEndian.not
	}

	loadFile { :unused :fileName |
		<primitive:
		const b = sl.primitiveValue(_fileName);
		evaluateFile(b);
		>
	}

	loadUrl { :unused :url |
		<primitive:
		const b = sl.primitiveValue(_url);
		evaluateUrl(b);
		>
	}

	localStorage { :self |
		<primitive:
		const a = sl.primitiveValue(_self);
		return a.window.localStorage; /* Storage */
		>
	}

	localTimeZoneOffsetInMinutes { :unused |
		<primitive:
		const aDate = new Date(0);
		const aFloat = aDate.getTimezoneOffset();
		return sl.slFloat(aFloat);
		>
	}

	methodDictionary { :self |
		<primitive:
		const a = sl.primitiveValue(_self);
		return sl.slMap(a.methodDictionary);
		>
	}

	nextRandomFloat { :self |
		self.randomNumberGenerator.next
	}

	packageDictionary { :self |
		<primitive:
		const a = sl.primitiveValue(_self);
		return sl.slMap(a.packageDictionary);
		>
	}

	preference { :self :path :defaultValue |
		self.preferencesReadPath(path.splitOn('/'), defaultValue)
	}

	preferences { :self |
		self.cached('preferences') {
			Record()
		}
	}

	preferencesRead { :self :key |
		<primitive:
		const a = sl.primitiveValue(_preferences_1(_self));
		const b = sl.primitiveValue(_key);
		return sl.slInferType(sl.preferencesRead(a, b), 'preferencesRead');
		>
	}

	preferencesReadPath { :self :path :defaultValue |
		path.isEmpty.if {
			self.error('System>>preferencesReadPath: empty path')
		} {
			let item = self.preferencesRead(path[1]);
			let index = 2L;
			{
				item.isNotNil & {
					index <= path.size
				}
			}.whileTrue {
				item := item.atIfAbsent(path[index]) { nil };
				index := index + 1L
			};
			item.ifNil {
				defaultValue
			}
		}
	}

	[printLine, postLine] { :self :aString |
		self.consoleNotification(aString)
	}

	pseudoSlotNameList { :unused |
		[
			'cache',
			'methodDictionary',
			'traitDictionary',
			'typeDictionary',
			'packageDictionary',
			'window',
			'library', /* Package */
			'transcript' /* Package */
		]
	}

	randomByteArray { :unused :anInteger |
		<primitive:
		const b = sl.primitiveValue(_anInteger);
		let byteArray = new Uint8Array(Number(b));
		crypto.getRandomValues(byteArray);
		return sl.slByteArray(byteArray);
		>
	}

	randomNumberGenerator { :self |
		self.cached('randomNumberGenerator') {
			Sfc32(
				self.absoluteTime.round
			)
		}
	}

	seedRandom { :self :seed |
		self.randomNumberGenerator.initialize!(seed)
	}

	sessionStorage { :self |
		self.window.sessionStorage
	}

	sessionTime { :unused |
		<primitive:
		return sl.slFloat(performance.now() / 1000.0);
		>
	}

	sessionTimeInMilliseconds { :unused |
		<primitive:
		return sl.slFloat(performance.now());
		>
	}

	smallIntegerMax { :unused |
		<primitive:
		return sl.slFloat(Number.MAX_SAFE_INTEGER);
		>
	}

	smallIntegerMin { :unused |
		<primitive:
		return sl.slFloat(Number.MIN_SAFE_INTEGER);
		>
	}

	splDirectory { :self |
		self.environmentVariable('SPL_DIR').ifNil {
			self.error('splDirectory: not set')
		}
	}

	splFileName { :self :aString |
		'%/%'.format(
			[
				self.splDirectory,
				aString
			]
		)
	}

	splOperatorCharacters { :self |
		self.cached('splOperatorCharacters') {
			'&*^@$=!>-<#%+?\\/~|'.characters
		}
	}

	splOperatorNameTable { :self |
		let table = self.splPunctuationCharacterNameTable;
		self.cached('splOperatorNameTable') {
			[
				'& * ^ @ $ = ! > - < # % + ? \\ / ~ |'
				'&& @* @> == !^ !> !+ !~ >= >> >~ -> - <= <! <- << <~ ++ \\\\ // != !== ||'
				'>>> <=> +++'
			].collect(words/1).++.collect { :each |
				each -> each.splOperatorTokenName(table)
			}.Record
		}
	}

	splOperatorSymbolTable { :self |
		self.cached('splOperatorSymbolTable') {
			(
				divide: '/',
				equal: '=',
				greater: '>',
				greaterEqual: '>=',
				identical: '==',
				less: '<',
				lessEqual: '<=',
				mod: '%',
				negate: '-',
				nonidentical: '!=',
				plus: '+',
				power: '^',
				quotient: '//',
				remainder: '\\\\',
				similar: '~',
				subtract: '-',
				times: '*',
				unequal: '!='
			)
		}
	}

	splPunctuationCharacterNameTable { :unused |
		<primitive:
		return sl.slRecord(sl.splPunctuationCharacterNameTable);
		>
	}

	splPunctuationCharacters { :unused |
		<primitive:
		return sl.slStringList(sl.splPunctuationCharacters.split(''));
		>
	}

	splUrl { :self :aString |
		Url('https://rohandrape.net/sw/spl/' ++ aString)
	}

	timing { :self :aFunction/0 |
		let beginTime = self.sessionTime;
		let answer = aFunction();
		let endTime = self.sessionTime;
		[endTime - beginTime, answer]
	}

	traitDictionary { :self |
		<primitive:
		const a = sl.primitiveValue(_self);
		return sl.slMap(a.traitDictionary);
		>
	}

	typeDictionary { :self |
		<primitive:
		const a = sl.primitiveValue(_self);
		return sl.slMap(a.typeDictionary);
		>
	}

	uniqueIdentifier { :self |
		let answer = self.cached('uniqueIdentifier') {
			1L
		};
		self.cache['uniqueIdentifier'] := answer + 1L;
		answer
	}

	uniqueIdentifier { :self :anInteger |
		self.cache['uniqueIdentifier'] := anInteger
	}

	window { :self |
		<primitive:
		const a = sl.primitiveValue(_self);
		return a.window; /* Window */
		>
	}

}

+Function {

	once { :self/0 |
		let cache = system.cached('onceCache') {
			WeakMap()
		};
		cache.atIfAbsentPut!(self/0) {
			self()
		}
	}

	once { :self/0 :where :key |
		where.cached(key, self/0)
	}

}

+Function {

	repeatedTiming { :self/0 :interval |
		let timeList = [];
		let currentTime = system.sessionTime;
		let endTime = currentTime + interval;
		let answer = self();
		{
			let previousTime = currentTime;
			currentTime := system.sessionTime;
			timeList.add!(currentTime - previousTime);
			currentTime < endTime
		}.whileTrue {
			self()
		};
		[
			timeList.trimmedMean([0.25 0.25]),
			answer
		]
	}

	timing { :self/0 |
		system.timing(self/0)
	}

}

+[Integer, @SmallInteger, String] {

	seedRandom { :self |
		system.seedRandom(self)
	}

}

+String {

	isSplOperatorCharacter { :self |
		<primitive:
		const a = sl.primitiveValue(_self);
		return sl.slBoolean(sl.isSplOperatorCharacter(a));
		>
	}

	isSplOperatorToken { :self |
		<primitive:
		const a = sl.primitiveValue(_self);
		return sl.slBoolean(sl.isSplOperatorToken(a));
		>
	}

	isSplPunctuationCharacter { :self |
		<primitive:
		const a = sl.primitiveValue(_self);
		return sl.slBoolean(sl.isSplPunctuationCharacter(a));
		>
	}

	isSplPunctuationToken { :self |
		<primitive:
		const a = sl.primitiveValue(_self);
		return sl.slBoolean(sl.isSplPunctuationToken(a));
		>
	}

	isSplSyntaxCharacter { :self |
		<primitive:
		const a = sl.primitiveValue(_self);
		return sl.slBoolean(sl.isSplSyntaxCharacter(a));
		>
	}

	isSplSyntaxToken { :self |
		<primitive:
		const a = sl.primitiveValue(_self);
		return sl.slBoolean(sl.isSplSyntaxToken(a));
		>
	}

	splCondenseProgramText { :self |
		let deleteAfter = RegularExpression(
			'([\\[\\(])\\s+',
			'g'
		);
		let deleteBefore = RegularExpression(
			'\\s+([\\]\\)\\.])',
			'g'
		);
		let a = self.normalizeWhitespace;
		let b = deleteAfter.replaceAllWith(a, '$1');
		let c = deleteBefore.replaceAllWith(b, '$1');
		c
	}

	splOperatorNameToken { :self |
		system
		.splOperatorNameTable
		.keyAtValueIfAbsent(self) {
			nil
		}
	}

	splOperatorSymbolToken { :self |
		system
		.splOperatorSymbolTable
		.atIfAbsent(self) {
			nil
		}
	}

	splOperatorTokenName { :self :table |
		self.isSplOperatorToken.if {
			self.splPunctuationTokenName(table)
		} {
			self.error('splOperatorTokenName: not operator token')
		}
	}

	splOperatorTokenName { :self |
		self.splOperatorTokenName(
			system.splPunctuationCharacterNameTable
		)
	}

	splParseExpression { :self |
		let tree = self.splParseTree;
		let f = { :e |
			let o = e.first;
			let p = e.allButFirst;
			o.caseOf(
				[
					'Apply' -> {
						SymbolicExpression(f(p[1]), p.allButFirst.collect(f/1))
					},
					'Arguments' -> {
						SymbolicExpression('𝓐', p.collect(f/1))
					},
					'Assignment' -> {
						SymbolicExpression('←', p.collect(f/1))
					},
					'Function' -> {
						SymbolicExpression('𝜆', p.collect(f/1))
					},
					'Identifier' -> {
						Symbol(p[1])
					},
					'Integer' -> {
						p[1].parseIntegerLiteral
					},
					'Let' -> {
						SymbolicExpression('≔', p.collect(f/1))
					},
					'List' -> {
						SymbolicExpression('𝓛', p.collect(f/1))
					},
					'Operator' -> {
						Symbol(p[1])
					},
					'Program' -> {
						SymbolicExpression('𝒫', p.collect(f/1))
					},
					'ReservedIdentifier' -> {
						p[1].caseOf(
							[
								'false' -> { false },
								'nil' -> { nil },
								'true' -> { true }
							]
						)
					},
					'Float' -> {
						p[1].parseFloat
					},
					'SmallInteger' -> {
						p[1].parseSmallInteger(10L)
					},
					'Statements' -> {
						p.collect(f/1)
					}
				]
			) {
				self.error('String>>splParseExpression', [o])
			}
		};
		f(tree)
	}

	splParseTree { :self |
		<primitive:
		const a = sl.primitiveValue(_self);
		return sl.slInferType(sl.rewriteSlToAst(a));
		>
	}

	splPunctuationTokenName { :self :table |
		self.characters.collect { :letter |
			table[letter]
		}.camelCase.stringCatenate
	}

	splPunctuationTokenName { :self |
		self.splPunctuationTokenName(
			system.splPunctuationCharacterNameTable
		)
	}

	splSimplify { :self |
		<primitive:
		const a = sl.primitiveValue(_self);
		return sl.slString(sl.rewriteSlToCore(a));
		>
	}

}
