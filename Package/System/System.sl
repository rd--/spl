/* Requires: Function Integer String */

System! : [Object, Cache, RandomNumberGenerator] {

	absoluteTime { :unused |
		<primitive:	/* (System) -> Float */
		return Date.now() / 1000.0;
		>
	}

	absoluteTimeInMilliseconds { :unused |
		<primitive:	/* (System) -> Float */
		return Date.now();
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
		<primitive:	/* (System) -> Map */
		const p1 = _self;
		return p1.cache;
		>
	}

	caches { :self |
		<primitive:	/* (System) -> CacheStorage */
		const p1 = _self;
		return p1.window.caches;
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
		const p2 = _message;
		console.error(p2);
		>
		nil
	}

	consoleNotification { :unused :message |
		<primitive:
		const p2 = _message;
		console.log(p2);
		>
		nil
	}

	consoleWarning { :unused :message |
		<primitive:
		const p2 = _message;
		console.warn(p2);
		>
		nil
	}

	evaluate { :self :aString |
		self.evaluateNotifying(aString) { :err |
			self.consoleError(err.printString)
		}
	}

	evaluateHostLanguage { :self :aString |
		<primitive:
		const p1 = _aString;
		return eval?.(`"use strict"; ${p1}`);
		>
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
		const p2 = _aString;
		return sl.evaluateForSignalling('*Interactive*', p2);
		>
	}

	floatEpsilon { :unused |
		<primitive:	/* (System) -> Float */
		return Number.EPSILON;
		>
	}

	floatMax { :unused |
		<primitive:	/* (System) -> Float */
		return Number.MAX_VALUE;
		>
	}

	floatMin { :unused |
		<primitive:	/* (System) -> Float */
		return Number.MIN_VALUE;
		>
	}

	homeDirectory { :self |
		self.environmentVariable('HOME').ifNil {
			self.error('homeDirectory: not set')
		}
	}

	hostNextRandomFloat { :unused |
		<primitive:	/* (System) -> Float */
		return Math.random();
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
		const p2 = _fileName;
		evaluateFile(p2);
		>
	}

	loadUrl { :unused :url |
		<primitive:
		const p2 = _url;
		evaluateUrl(p2);
		>
	}

	localStorage { :self |
		<primitive:	/* (System) -> Storage */
		const p1 = _self;
		return p1.window.localStorage;
		>
	}

	localTimeZoneOffsetInMinutes { :unused |
		<primitive:	/* (System) -> Float */
		const r = new Date(0);
		return r.getTimezoneOffset();
		>
	}

	methodDictionary { :self |
		<primitive:	/* (System) -> Map */
		const p1 = _self;
		return p1.methodDictionary;
		>
	}

	nextRandomFloat { :self |
		self.randomNumberGenerator.next
	}

	packageDictionary { :self |
		<primitive:	/* (System) -> Map */
		const p1 = _self;
		return p1.packageDictionary;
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
		const p1 = _preferences_1(_self);
		const p2 = _key;
		return sl.preferencesRead(p1, p2);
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
		<primitive:	/* (System, Integer) -> ByteArray */
		const p2 = _anInteger;
		let byteArray = new Uint8Array(Number(p2));
		crypto.getRandomValues(byteArray);
		return byteArray;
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
		<primitive:	/* (System) -> Float */
		return performance.now() / 1000.0;
		>
	}

	sessionTimeInMilliseconds { :unused |
		<primitive:	/* (System) -> Float */
		return performance.now();
		>
	}

	smallIntegerMax { :unused |
		<primitive:	/* (System) -> Float */
		return Number.MAX_SAFE_INTEGER;
		>
	}

	smallIntegerMin { :unused |
		<primitive:	/* (System) -> Float */
		return Number.MIN_SAFE_INTEGER;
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
		<primitive:	/* (System) -> Record */
		return sl.splPunctuationCharacterNameTable;
		>
	}

	splPunctuationCharacters { :unused |
		<primitive:	/* (System) -> String[] */
		return sl.splPunctuationCharacters.split('');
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
		<primitive:	/* (System) -> Map */
		const p1 = _self;
		return p1.traitDictionary;
		>
	}

	typeDictionary { :self |
		<primitive:	/* (System) -> Map */
		const p1 = _self;
		return p1.typeDictionary;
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
		<primitive:	/* (System) -> Window */
		const p1 = _self;
		return p1.window;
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

+[Integer, String] {

	seedRandom { :self |
		system.seedRandom(self)
	}

}

+String {

	isSplOperatorCharacter { :self |
		<primitive:	/* (String) -> Boolean */
		const p1 = _self;
		return sl.isSplOperatorCharacter(p1);
		>
	}

	isSplOperatorToken { :self |
		<primitive:	/* (String) -> Boolean */
		const p1 = _self;
		return sl.isSplOperatorToken(p1);
		>
	}

	isSplPunctuationCharacter { :self |
		<primitive:	/* (String) -> Boolean */
		const p1 = _self;
		return sl.isSplPunctuationCharacter(p1);
		>
	}

	isSplPunctuationToken { :self |
		<primitive:	/* (String) -> Boolean */
		const p1 = _self;
		return sl.isSplPunctuationToken(p1);
		>
	}

	isSplSyntaxCharacter { :self |
		<primitive:	/* (String) -> Boolean */
		const p1 = _self;
		return sl.isSplSyntaxCharacter(p1);
		>
	}

	isSplSyntaxToken { :self |
		<primitive:	/* (String) -> Boolean */
		const p1 = _self;
		return sl.isSplSyntaxToken(p1);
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
		const p1 = _self;
		return sl.rewriteSlToAst(p1);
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
		<primitive:	/* (String) -> String */
		const p1 = _self;
		return sl.rewriteSlToCore(p1);
		>
	}

}
