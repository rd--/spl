/* Requires: LibraryItem Tuning */

ScalaTuning : [Object, Tuning] {

	| tuningRecord | <Record>

	RatioTuning { :self |
		RatioTuning(self.ratios)
	}

	cents { :self |
		let answer = self.pitches;
		answer.addFirst!(0);
		answer
	}

	degree { :self |
		self.tuningRecord['degree']
	}

	description { :self |
		self.tuningRecord['description']
	}

	isRational { :self |
		self.tuningRecord.includesKey('limit')
	}

	name { :self |
		self.tuningRecord['name']
	}

	octave { :self |
		let octave = self.tuningRecord['octave'];
		octave.isNumber.if {
			octave.centsToRatio
		} {
			octave.isList.if {
				let [numerator, denominator] = octave;
				Fraction(numerator, denominator)
			} {
				self.error('octave: invalid octave')
			}
		}
	}

	pitches { :self |
		self.tuningRecord['pitches'].collect { :each |
			each.isNumber.if {
				each
			} {
				each.isList.if {
					let [numerator, denominator] = each;
					Fraction(numerator, denominator)
				} {
					self.error('pitches: invalid pitch')
				}
			}
		}
	}

	primeLimit { :self |
		self.tuningRecord['limit']
	}

	ratios { :self |
		let answer = self.pitches;
		answer.allSatisfy(isRational/1).ifFalse {
			self.error('ratios: non-ratio pitch')
		};
		answer.addFirst!(1/1);
		answer
	}

	tuningLatticeGraph { :self |
		self.isRational.if {
			RatioTuning(self).tuningLatticeGraph
		} {
			self.error('tuningLatticeGraph: irrational')
		}
	}

}

+Record {

	ScalaTuning { :self |
		uncheckedScalaTuning(self)
	}

}

+System {

	scalaIntervalArchive { :self |
		self.requireLibraryItem('ScalaIntervalArchive')
	}

	scalaRationalTuningArchive { :self |
		self.cached('scalaRationalTuningArchive') {
			self.scalaTuningArchive.select { :each |
				each.isRational
			}.collect { :each |
				RatioTuning(each)
			}
		}
	}

	scalaScaleArchive { :self |
		self.requireLibraryItem('ScalaScaleArchive')
	}

	scalaTuningArchive { :self |
		self.requireLibraryItem('ScalaTuningArchive')
	}

	scalaTuningMetaArchive { :self |
		self.requireLibraryItem('ScalaTuningMetaArchive')
	}

}

+[Float, Fraction, Integer] {

	intervalName { :self |
		system.scalaIntervalArchive.keyAtValueIfAbsent(
			self
		) {
			'*unnamed interval*'
		}.replaceApostropheWithRightSingleQuotationMark
	}

	intervalName { :self :n |
		self.intervalName.splitOn(', ').take(n).stringJoin(', ')
	}

	intervalNameList { :self |
		self.intervalName.splitOn(', ')
	}

}

+String {

	namedInterval { :self |
		let archive = system.scalaIntervalArchive;
		archive.atIfAbsent(self) {
			archive.keys.detectIfFoundIfNone { :key |
				key.splitOn(', ').includes(self)
			} { :key |
				archive.at(key)
			} {
				self.error('namedInterval: no such interval')
			}
		}
	}

	namedTuning { :self |
		system.scalaTuningArchive.atIfAbsent(self) {
			self.error('namedTuning: no such tuning')
		}
	}

}

+List {

	intervalName { :self |
		self.collect(intervalName/1)
	}

	intervalName { :self :n |
		self.collect { :x |
			x.intervalName(n)
		}
	}

	tuningName { :self |
		self.isVector.if {
			system.scalaRationalTuningArchive.detectIfFoundIfNone { :each |
				each.ratios ~ self
			} { :each |
				each.name
			} {
				'*unnamed tuning*'
			}
		} {
			self.collect(tuningName/1)
		}
	}

}

LibraryItem(
	name: 'ScalaScaleArchive',
	category: 'Music/Tuning',
	url: 'https://rohandrape.net/sw/hmt/data/json/scala-modenam.json',
	mimeType: 'application/json',
	parser: { :libraryItem |
		libraryItem.collect { :each |
			let [zeroIndexedStartIndex, intervals, description] = each;
			Scale(
				intervals.L,
				description,
				zeroIndexedStartIndex.L + 1L
			)
		}
	}
)

LibraryItem(
	name: 'ScalaIntervalArchive',
	category: 'Music/Tuning',
	url: 'https://rohandrape.net/sw/hmt/data/json/scala-intnam.json',
	mimeType: 'application/json',
	parser: { :libraryItem |
		let answer = Record();
		libraryItem.keysAndValuesDo { :key :value |
			let [n, d] = value;
			answer.add!(
				key -> Fraction(n, d)
			)
		};
		answer
	}
)

LibraryItem(
	name: 'ScalaTuningArchive',
	category: 'Music/Tuning',
	url: 'https://rohandrape.net/sw/hmt/data/json/scala-db.json',
	mimeType: 'application/json',
	parser: { :libraryItem |
		libraryItem.collect(ScalaTuning/1)
	}
)

LibraryItem(
	name: 'ScalaTuningMetaArchive',
	category: 'Music/Tuning',
	url: 'https://rohandrape.net/sw/hmt/data/json/scala-meta-au.json',
	mimeType: 'application/json',
	parser: identity/1
)
