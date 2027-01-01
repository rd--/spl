+RatioTuning {

	htmlView { :self |
		let ratios = self.ratios;
		let primesVector = self.tuningLatticeDerivedPrimesVector([3 5 7 11 13 17 19 23]);
		let div = 'div'.createElement;
		let overviewTable = Table(
			[
				['Size', self.size.integerString],
				['Limit', self.primeLimit.integerString],
				['Description', self.description],
				['Octave', self.octave.printString],
				['Primes', self.tuningLatticePrimes(false).printString]
			]
		);
		let tuningTable = Table(
			[
				[1 .. self.size],
				ratios,
				ratios.collect { :each |
					primesVector.ifNil {
						'*'
					} {
						each.tuningLatticeVectorString(primesVector)
					}
				},
				self.cents.round,
				self.integers
			].transpose
		);
		div.appendChildren(
			[
				system.window.document.parseHtml(overviewTable.htmlString),
				primesVector.ifNil {
					'No drawing'.TextParagraph
				} {
					self.tuningLatticeDrawing(
						primesVector,
						1.0.gradyTuningLatticeCoordinates
					)
				},
				system.window.document.parseHtml(tuningTable.htmlString)
			]
		);
		div
	}

	tuningLatticeDrawing { :self :primes :unitVector |
		self.tuningLatticeGraph(
			primes,
			unitVector
		).asSvgElement(
			1.0,
			{ :each | each * 80 }
		)
	}

}

+SmallKansas {

	ScalaJiTuningBrowser { :self :jiTunings |
		let sizes = jiTunings.collect(size/1).values.unique(==).collect(integerString/1);
		let selectedSize = nil;
		let selectedLimit = nil;
		self.ColumnBrowser(
			'Scala Ji Tuning Browser', 'text/html', false, true, [1, 1, 4], nil
		) { :unusedDetail |
			nil
		} { :browser :path |
			path.size.caseOf(
				[
					0L -> {
						browser.setStatus('Size/Limit/Name');
						sizes
					},
					1L -> {
						browser.setStatus('Size = ' ++ path[1L]);
						selectedSize := path[1L].parseDecimalInteger;
						jiTunings.select { :each |
							each.size = selectedSize
						}.collect { :each |
							each.primeLimit
						}.values
						.copyWithoutIdenticalElements
						.sort
						.collect(integerString/1)
					},
					2L -> {
						browser.setStatus(
							[
								'Size = ', path[1L], ', ',
								'Limit = ', path[2L]
							].stringJoin
						);
						selectedLimit := path[2L].parseDecimalInteger;
						jiTunings.select { :each |
							each.size = selectedSize & {
								each.primeLimit = selectedLimit
							}
						}.indices
					},
					3L -> {
						let jiTuning = jiTunings[path[3L]];
						browser.setStatus(jiTuning.description);
						jiTuning.htmlView.outerHtml
					}
				]
			)
		}
	}

}

ScalaJiTuningBrowser : [Object, SmallKansan] {

	openIn { :self :smallKansas :event |
		system.awaitLibraryItem(
			'ScalaTuningArchive'
		) {
			let tuningList = system.scalaRationalTuningArchive;
			smallKansas.addFrame(
				smallKansas.ScalaJiTuningBrowser(tuningList),
				event
			)
		}
	}

}
