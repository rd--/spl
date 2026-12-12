/* Requires: Cache */

+Record {

	codeBlockImageIdentifier { :codeBlock |
		codeBlock['attributes'][codeBlock.codeBlockImageType]
	}

	codeBlockImageType { :codeBlock |
		let attributes = codeBlock['attributes'];
		['png' 'svg'].detect { :each |
			attributes.includesKey(each)
		}
	}

	codeBlockIsImage { :codeBlock |
		let attributes = codeBlock['attributes'];
		['png' 'svg'].anySatisfy { :each |
			attributes.includesKey(each)
		}
	}

}

HelpFile : [Object, Equal, Cache] {

	| origin source cache |

	categories { :self |
		self.readCommaSeparatedField('Categories: ')
	}

	codeBlockImageFileName { :self :codeBlock |
		system.splFileName(
			'Help/Image/%-%.%'.format(
				[
					self.originName,
					codeBlock.codeBlockImageIdentifier,
					codeBlock.codeBlockImageType
				]
			)
		)
	}

	codeBlocks { :self |
		self.cached('codeBlocks') {
			self.markdown.codeBlocks.collect { :each |
				let information = each['information'];
				information.isEmpty.if {
					each['attributes'] := Record()
				} {
					each['attributes'] := information.parseUnquotedAttributeList
				};
				each
			}
		}
	}

	codeBlocksWithAttribute { :self :key :value |
		self.codeBlocks.select { :each |
			each['attributes'].includesAssociation(key -> value)
		}
	}

	codeBlocksWithKey { :self :key |
		self.codeBlocks.select { :each |
			each['attributes'].includesKey(key)
		}
	}

	definitionCodeBlocks { :self |
		self.codeBlocksWithKey('definition')
	}

	description { :self |
		let index = 3L;
		self.hasSignatures.ifTrue {
			index := index + self.signatures.size + 1L
		};
		self.paragraphFrom(index)
	}

	documentationTests { :self |
		self.cached('documentationTests') {
			self.lines.extractDocumentationTests
		}
	}

	evaluateDefinitionCodeBlocks { :self |
		self.codeBlocksWithKey('definition').do { :each |
			system.evaluate(each['contents'])
		}
	}

	extractDocumentationTests { :self |
		self.lines.extractDocumentationTests
	}

	fencedCodeBlockLineRanges { :self |
		let answer = [];
		self.markdown.do { :each |
			(each['type'] = 'codeBlock').ifTrue {
				let [start, end] = each['sourcePosition'];
				self.lines[start[1L]].isCodeFence.ifTrue {
					answer.add!(Range(start[1L], end[1L], 1L))
				}
			}
		};
		answer
	}

	guides { :self |
		self.readCommaSeparatedField('Guides: ')
	}

	hasDocumentationTests { :self |
		self.documentationTests.isNotEmpty
	}

	hasRationale { :self |
		self.rationale.isNotEmpty
	}

	hasReferences { :self |
		self.references.isNotEmpty
	}

	hasSignatures { :self |
		self.signatures.isNotEmpty
	}

	hasUnicode { :self |
		self.unicode.isNotEmpty
	}

	hasValidImageSequence { :self |
		let c = self.imageCodeBlocks;
		c.isEmpty | {
			let l = c.collect { :each |
				each.codeBlockImageIdentifier.asciiValue
			};
			let k = l.size;
			let a = 'A'.asciiValue;
			(l != [a .. a + k])
		}
	}

	helpPrograms { :self |
		let paragraphs = self.paragraphs;
		let topic = self.originName;
		let language = 'spl';
		paragraphs.detectIndices { :each |
			each.beginsWith('~~~spl')
		}.collect { :i |
			let commentary = paragraphs[i - 1L];
			let codeBlock = paragraphs[i].lines;
			let annotations = codeBlock[1L].allButFirst(6).parseUnquotedAttributeList;
			let programText = codeBlock.allButFirstAndLast.unlines;
			let helpProgram = HelpProgram(topic, language, commentary, annotations, programText);
			helpProgram.isImageProgram.ifTrue {
				(helpProgram.markdownImageReference != paragraphs[i + 1L]).ifTrue {
					['helpPrograms: Image reference mismatch?', topic, annotations].printLine
				}
			};
			helpProgram
		}
	}

	imageCodeBlocks { :self |
		self.codeBlocks.select(codeBlockIsImage/1)
	}

	imageHelpPrograms { :self |
		self.helpPrograms.select(isImageProgram/1)
	}

	isEqualBy { :self :anObject :aFunction/2 |
		anObject.isHelp & {
			self.isEqualByAtNamedSlots(
				anObject,
				['origin' 'source'],
				aFunction/2
			)
		}
	}

	isGuideFile { :self |
		self.origin.pathName.includesSubstring('Help/Guide')
	}

	isReferenceFile { :self |
		self.origin.pathName.includesSubstring('Help/Reference')
	}

	lines { :self |
		self.cached('lines') {
			self.source.lines
		}
	}

	linesFromWhile { :self :index :aFunction/2 |
		let lines = self.lines;
		let limit = lines.size;
		let answer = [];
		{
			index <= limit & {
				aFunction(lines[index], index)
			}
		}.whileTrue {
			answer.add!(lines[index]);
			index := index + 1
		};
		answer
	}

	markdown { :self |
		self.cached('markdown') {
			Markdown(self.source)
		}
	}

	name { :self |
		self.cached('name') {
			let entry = self.lines[1];
			entry.beginsWith('# ').if {
				entry.drop(2)
			} {
				self.error('HelpFile>>name', [entry])
			}
		}
	}

	nameOrTokenName { :self |
		self.isReferenceFile.if {
			let firstWord = self.name.words.first;
			firstWord.isSplOperatorName.if {
				firstWord.splOperatorTokenName
			} {
				firstWord
			}
		} {
			self.name
		}
	}

	oeisHelpPrograms { :self |
		self.helpPrograms.select(isOeisProgram/1)
	}

	oeisReferences { :self |
		self.lines
		.collect { :s |
			s.matchRegularExpression('oeis.org/A[0-9]+')
		}.deleteMissing
		.collect { :s |
			s.last(7L)
		}.lexicographicSort
		.nub
	}

	originName { :self |
		self.origin.fileNameWithoutExtensions.decodeUri
	}

	paragraphFrom { :self :index |
		self.linesFromWhile(index) { :each :unusedIndex |
			each.isNotEmpty
		}
	}

	paragraphs { :self |
		self.cached('paragraphs') {
			self.source.paragraphs
		}
	}

	rationale { :self |
		self.readParagraphField('_Rationale_:')
	}

	readCommaSeparatedField { :self :prefix |
		self.cached(prefix) {
			self.lines.detectIfFoundIfNone { :each |
				each.beginsWith(prefix)
			} { :item |
				item.drop(prefix.size).splitOn(', ')
			} {
				[]
			}
		}
	}

	readParagraphField { :self :prefix |
		self.cached(prefix) {
			let lines = self.lines;
			let limit = lines.size;
			let index = lines.findFirst { :each |
				each = prefix
			};
			index.isPositive.if {
				self.linesFromWhile(index + 1) { :each :unusedIndex |
					each.isNotEmpty
				}
			} {
				[]
			}
		}
	}

	references { :self |
		self.readParagraphField('References:')
	}

	seeAlso { :self |
		self.readCommaSeparatedField('See also: ')
	}

	signatures { :self |
		self.linesFromWhile(3) { :each :unusedIndex |
			each.beginsWith('- _')
		}
	}

	synopsis { :self |
		self.description.unlines.sentences.first
	}

	terseReferenceEntry { :self :options |
		let testCount = 0L;
		let passCount = 0L;
		let errorCount = 0L;
		(self.documentationTests.size > 0L).ifTrue {
			let verboseLevel = options['verboseLevel'];
			self.evaluateDefinitionCodeBlocks;
			self.documentationTests.do { :each |
				testCount := testCount + 1L;
				(verboseLevel > 1L).ifTrue {
					('	' ++ each.format).printLine
				};
				{
					each.evaluate
				}.ifError { :unusedError |
					('	ERROR: ' ++ each.format).printLine;
					errorCount := errorCount + 1L;
					false
				}.if {
					passCount := passCount + 1L
				} {
					('	FAIL: ' ++ each.format).printLine
				}
			}
		};
		[testCount, passCount, errorCount]
	}

	unicode { :self |
		self.readCommaSeparatedField('Unicode: ')
	}

	unspecifiedCodeBlocks { :self |
		self.codeBlocks.reject { :each |
			each['contents'].isDocumentationTestString | {
				each['attributes'].isEmpty.not
			}
		}
	}

	writeImageFiles { :self |
		let verboseLevel = 0;
		(verboseLevel > 0).ifTrue {
			['writeImageFiles', self.name].printLine
		};
		self.writePngImageFiles;
		self.writeSvgImageFiles
	}

	writePngImageFiles { :self |
		self.evaluateDefinitionCodeBlocks;
		self.codeBlocksWithKey('png').do { :each |
			let fileName = self.codeBlockImageFileName(each);
			fileName.printLine;
			system.evaluate(each['contents']).writePng(fileName)
		}
	}

	writeSvgImageFiles { :self |
		self.evaluateDefinitionCodeBlocks;
		self.codeBlocksWithKey('svg').do { :each |
			let fileName = self.codeBlockImageFileName(each);
			fileName.printLine;
			system.evaluate(each['contents']).drawing.writeSvg(fileName)
		}
	}

}

+[String, URL] {

	HelpFile { :origin :source |
		newHelpFile().initializeSlots(origin, source, Record())
	}

}

+String {

	helpFileName { :topic :extension |
		'Help/%/%.help%'.format(
			[
				topic.includes(' ').if {
					'Guide'
				} {
					'Reference'
				},
				topic,
				extension
			]
		)
	}

	helpFileName { :topic |
		topic.helpFileName('.sl')
	}

}

+System {

	helpFiles { :self :kind |
		self.cached('helpFiles' ++ kind) {
			let answer = [];
			self.helpFilesDo(
				kind, '.*', 0
			) { :each |
				answer.add!(each)
			};
			answer
		}
	}

	helpFilesDo { :self :kind :pattern :verboseLevel :aFunction/1 |
		let directoryName = self.splFileName('Help/' ++ kind);
		self
		.readDirectoryFileNames(directoryName)
		.sort
		.select { :each |
			each.endsWith('.help.sl') & {
				each.pathBaseName.matchesRegularExpression(pattern)
			}
		}.do { :each |
			let text = system.readTextFile(each);
			let help = HelpFile(
				each.fileUrl,
				text
			);
			(verboseLevel > 0).ifTrue {
				each.printLine
			};
			aFunction(help)
		}
	}

	helpImageIndex { :self :options |
		[
			'# Help Image Index',
			''
		] ++ self.helpProgramDictionary(
			isImageProgram/1
		).keysAndValuesCollect { :n :e |
			[
				'- `%`'.format([n])
			] ++ e.withIndexCollect { :p :i |
				let imageTitle = options['imageProgramText'].if {
					' "%"'.format([p.condensedProgramText])
				} {
					''
				};
				[n, e.size, i].printLine;
				'  %. ![](Help/Image/%%)'
				.format(
					[
						i,
						p.imageFileName,
						imageTitle
					]
				)
			}
		}.values.catenate
	}

	helpImageIndex { :self |
		self.helpImageIndex(
			(
				imageProgramText: false
			)
		)
	}

	helpImageProgramsText { :self :options |
		system.helpProgramsSelect(
			isImageProgram/1
		).collect { :p |
			p.markdownText(options)
		}
	}

	helpProgramDictionary { :self |
		self.cached('helpProgramDictionary') {
			let answer = Record();
			self.helpFiles('Reference').do { :each |
				let p = each.helpPrograms;
				p.ifNotEmpty {
					answer.add!(each.originName -> p)
				}
			};
			answer
		}
	}

	helpProgramDictionary { :self :aFunction/1 |
		self.helpProgramDictionary.collect { :each |
			each.select(aFunction/1)
		}.select(isNotEmpty/1)
	}

	helpProgramTable { :self |
		self.cached('helpProgramTable') {
			self.helpProgramDictionary.keysAndEachValue
		}
	}

	helpProgramTable { :self :aFunction/1 |
		self.helpProgramTable.select { :each |
			aFunction(each[2])
		}
	}

	helpProgramsDo { :self :aFunction/1 |
		self.helpFiles('Reference').do { :helpFile |
			helpFile.helpPrograms.do(aFunction/1)
		}
	}

	helpProgramsSelect { :self :aFunction/1 |
		let answer = [];
		self.helpProgramsDo { :each |
			aFunction(each).ifTrue {
				answer.add!(each)
			}
		};
		answer
	}

	oeisImageIndex { :self |
		let oeisPrograms = self.helpProgramsSelect(
			isOeisProgram/1
		);
		let oeisIdentifiers = oeisPrograms.collect(
			oeisIdentifier/1
		).unique(==);
		[
			'# Integer Sequence Image Index',
			''
		] ++ oeisIdentifiers.collect { :i |
			[
				'- [%](https://oeis.org/%/)'.format([i, i]),
				oeisPrograms.select { :p |
					p.oeisIdentifier = i
				}.withIndexCollect { :p :j |
					'  %. %'.format([j, p.markdownImageReference])
				}
			]
		}.flatten
	}

	oeisImageProgramsText { :self :options |
		system.helpProgramsSelect(
			isImageProgram/1.predicateAnd(
				isOeisProgram/1
			)
		).sortOn!(
			oeisIdentifier/1
		).collect { :p |
			p.markdownText(options)
		}
	}

	readHelpFile { :self :topic |
		let fileName = self.splFileName(
			topic.helpFileName
		);
		HelpFile(
			fileName.fileUrl,
			self.readTextFile(fileName)
		)
	}

}

+String {

	helpFilePreprocessor { :topic |
		let inputFilePath = topic.helpFileName('.pre').splFilePath;
		inputFilePath.helpFragmentPreprocessor
	}

	helpFragment { :topic :key :value |
		let helpFile = system.readHelpFile(topic);
		let [codeBlock] = helpFile.codeBlocksWithAttribute(key, value);
		codeBlock.at('contents')
	}

	helpFragment { :topic :key :value :indices |
		let helpFile = system.readHelpFile(topic);
		let paragraphs = helpFile.paragraphs;
		let prefix = '~~~spl %=%'.format([key, value]);
		let index = paragraphs.detectIndex { :each |
			each.beginsWith(prefix)
		};
		let codeFragment = paragraphs[index].lines.allButFirstAndLast;
		[
			paragraphs.atAll(index + indices),
			codeFragment.unlines
		]
	}

	helpFragmentPreprocessor { :inputText |
		inputText.lines.collect { :line |
			line.beginsWith('<<<').if {
				let [a, b, c] = line.drop(3).splitOn(',');
				let [d, e] = helpFragment(a, b, c, [-1, 1]);
				[
					d[1],
					'',
					'```',
					e.withoutTrailingBlanks,
					'```',
					'',
					d[2]
				].stringIntercalate('\n')
			} {
				line
			}
		}.unlines
	}

}

+FilePath {

	helpFragmentPreprocessor { :inputFilePath :outputFilePath |
		let inputText = inputFilePath.readTextFile;
		let outputText = inputText.helpFragmentPreprocessor;
		outputFilePath.writeTextFile(outputText)
	}

	helpFragmentPreprocessor { :inputFilePath |
		let inputText = inputFilePath.readTextFile;
		let outputFilePath = inputFilePath.replaceExtension('.pre', '.sl');
		inputFilePath.helpFragmentPreprocessor(outputFilePath)
	}

}
