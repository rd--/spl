+Integer {

	sparseMatrixMixer { :numOutputs :inputList :sparseMatrix :zero |
		let answer = List(numOutputs, zero);
		sparseMatrix.do { :each |
			let [inputIndex, outputIndex, gain] = each;
			/* ['SparseMatrixMixer', each].printLine; */
			answer[outputIndex] := answer[outputIndex] + inputList[inputIndex] * gain
		};
		answer
	}

	sparseMatrixMixer { :numOutputs :inputList :sparseMatrix |
		sparseMatrixMixer(numOutputs, inputList, sparseMatrix, dc(0.0))
	}

}

+@Cache {

	mixRuleSparseMatrixTable { :self |
		self.cache.atIfAbsentPut!('mixRuleSparseMatrixTable') {
			let ones = { :k |
				List(k, 1)
			};
			(
				'2×2→1×4': [
					4.iota,
					4.iota,
					4.ones
				].transpose,
				'4×2→1×4': [
					8.iota,
					[1 2 2 3 3 4 4 1],
					8.ones
				].transpose,
				'4×2→1×8': [
					8.iota,
					8.iota,
					8.ones
				].transpose,
				'8×2→1×8': [
					16.iota,
					[1 2 2 3 3 4 4 5 5 6 6 7 7 8 8 1],
					16.ones
				].transpose,
				'8×2→2×4': [
					16.iota,
					[0 4] +.x [1 2 2 3 3 4 4 1],
					16.ones
				].transpose,
				'16×2→2×8': [
					32.iota,
					[0 8] +.x [1 2 2 3 3 4 4 5 5 6 6 7 7 8 8 1],
					32.ones
				].transpose,
				'16×2→4×4': [
					32.iota,
					[0 4 8 12] +.x [1 2 2 3 3 4 4 1],
					32.ones
				].transpose,
				'2×2→1×8': [
					4.iota,
					[8 2 4 6],
					4.ones
				].transpose,
				'3×2→1×8': [
					6.iota,
					[8 2 7 3 6 4],
					6.ones
				].transpose,
				'3×6→1×2+1×8+2×4': [
					18.iota,
					18.iota,
					18.ones
				].transpose,
				'4×2→1×8': [
					8.iota,
					8.iota,
					8.ones
				].transpose,
				'5×2→1×2+1×8': [
					10.iota,
					10.iota,
					10.ones
				].transpose,
				'6×2→1×8+2×4': [
					12.iota,
					12.iota,
					12.ones
				].transpose,
				'7×2→1×8+2×4': [
					14.iota,
					14.iota,
					14.ones
				].transpose,
				'8×1→1×8': [
					8.iota,
					8.iota,
					8.ones
				].transpose,
				'9×2→1×2+1×8+2×4': [
					18.iota,
					18.iota,
					18.ones
				].transpose,
				'10×2→1×2+1×8+2×4': [
					20.iota,
					[
						[1 2],
						[2 10] +.x 8.iota,
						2 + [1 5]
					].catenate,
					20.ones
				].transpose,
				'11×2→1×2+1×8+2×4': [
					22.iota,
					[
						[1 2],
						[2 10] +.x 8.iota,
						2 + [1 5 3 7]
					].catenate,
					22.ones
				].transpose,
				'12×2→1×2+1×8+2×4': [
					24.iota,
					[
						[1 2],
						[2 10] +.x 8.iota,
						2 + [1 5 3 7 4 8]
					].catenate,
					24.ones
				].transpose,
				'13×2→1×2+1×8+2×4': [
					26.iota,
					[
						[1 2],
						[2 10] +.x 8.iota,
						2 + [1 5 3 7 4 8 2 6]
					].catenate,
					26.ones
				].transpose,
				'1×8+2×4→1×8+2×4': [
					16.iota,
					16.iota,
					16.ones
				].transpose,
				'16×2→1×8+2×4': [
					32.iota,
					[
						[1 2 2 3 3 4 4 5 5 6 6 7 7 8 8 1],
						[8 12] +.x [1 2 2 4 4 3 3 1]
					].catenate,
					32.ones
				].transpose
			)
		}
	}

}

+List {

	lowFrequencySendsSparseMatrix { :self |
		let lowFrequency = system.preference(
			[
				'ScSynth'
				'Outputs'
				'Mixer'
				'LowFrequency'
			],
			('Sends': [], 'Gain': 1.0)
		);
		1.toCollect(self.shape.sum) { :input |
			[
				input,
				lowFrequency['Sends'].atWrap(input),
				lowFrequency['Gain']
			]
		}
	}

	mixDeriveMatrixName { :self |
		RunArray(
			self.collect(size/1)
		).runLengthsAndValuesCollect { :run :value |
			[
				run.integerString,
				value.integerString
			].stringIntercalate('×')
		}.stringIntercalate('+')
	}

	mix { :self :ruleTable |
		let derivedPrefix = self.mixDeriveMatrixName ++ '→';
		/* ['mix', ruleTable, derivedPrefix].printLine; */
		self.mixByAvailableNamedRule(
			derivedPrefix,
			ruleTable
		)
	}

	mix { :self |
		let ruleTable = system.preference(
			[
				'ScSynth'
				'Outputs'
				'Mixer'
				'RuleTable'
			],
			[['1×2', [1, 2]]]
		);
		self.mix(ruleTable)
	}

	mixByAvailableNamedRule { :self :prefix :ruleTable |
		let sparseMatrixTable = system.mixRuleSparseMatrixTable;
		withReturn { :return/1 |
			ruleTable.do { :each |
				let [name, busesByIndex] = each;
				/* ['mixByAvailableNamedRule', each, prefix].printLine; */
				sparseMatrixTable.atIfPresent(prefix ++ name) { :entries |
					let inputs = self.catenate;
					let reindexedEntries = entries.collect { :entry |
						[
							entry.first,
							busesByIndex[entry.second],
							entry.third
						]
					};
					let channelCount = reindexedEntries.collect(second/1).max;
					/* ['mixByAvailableNamedRule', channelCount, self.shape, reindexedEntries].printLine; */
					sparseMatrixMixer(
						channelCount,
						self.catenate,
						reindexedEntries ++ self.lowFrequencySendsSparseMatrix
					).return
				}
			};
			self.sum
		}
	}

}

+List {

	optimisedSum { :self |
		(self.size >= 4).if {
			let prefix = plus(self[1], self[2], self[3], self[4]);
			(self.size = 4).if {
				prefix
			} {
				prefix + optimisedSum(self.copyFromTo(5, self.size))
			}
		} {
			self.sum
		}
	}

	splay { :inList :spread |
		let numberOfChannels = system.scSynth.mainOutputs;
		let orientation = system.scSynth.mainOrientation;
		(
			inList.size = numberOfChannels & {
				spread.isFloat & {
					spread = 1
				}
			}
		).if {
			inList
		} {
			(numberOfChannels = 2).if {
				splay2(inList, spread, 1, 0, true)
			} {
				splayAz(numberOfChannels, inList, spread, 1, 2, 0, orientation, true)
			}
		}
	}

	splay { :inList |
		splay(inList, 1)
	}

}

+[Ugen, List] {

	eqPan { :input :position |
		let numberOfChannels = system.scSynth.mainOutputs;
		let orientation = system.scSynth.mainOrientation;
		(numberOfChannels = 2).if {
			eqPan2(input, position)
		} {
			panAz(numberOfChannels, input, position, 1, 2, orientation)
		}
	}

}
