WeavingInformationFile : [Object] {

	| weavingRecord | <Record>

	drawdownMatrix { :self :m :n |
		self.hasLiftplan.if {
			self.liftplanMatrix.take(m).dot(
				self.threadingMatrix.collect { :each |
					each.take(n)
				}
			)
		} {
			drawdownMatrix(
				self.threadingMatrix.collect { :each |
					each.take(n)
				},
				self.tieupMatrix,
				self.treadlingMatrix.take(m)
			)
		}
	}

	drawdownMatrix { :self |
		self.hasLiftplan.if {
			self.liftplanMatrix.dot(
				self.threadingMatrix
			)
		} {
			drawdownMatrix(
				self.threadingMatrix,
				self.tieupMatrix,
				self.treadlingMatrix
			)
		}
	}

	hasLiftplan { :self |
		self.hasSection('LIFTPLAN')
	}

	hasSection { :self :sectionName |
		self.weavingRecord.keys.includes(sectionName)
	}

	liftplanMatrix { :self |
		self.hasLiftplan.if {
			let r = self.liftplanRecord;
			let m = r.size;
			let n = self.shafts;
			r.weavingInformationFileRecordToMatrix(m, n)
		} {
			liftplanMatrix(
				self.tieupMatrix,
				self.treadlingMatrix
			)
		}
	}

	liftplanRecord { :self |
		self.weavingRecord.at('LIFTPLAN')
	}

	shafts { :self |
		self.weaving.at('Shafts').L
	}

	threadingMatrix { :self |
		let r = self.threadingRecord;
		let m = r.size;
		let n = self.shafts;
		r.weavingInformationFileRecordToMatrix(m, n).transpose
	}

	threadingRecord { :self |
		self.weavingRecord.at('THREADING')
	}

	tieupMatrix { :self |
		self.tieupRecord
		.weavingInformationFileRecordToMatrix(
			self.treadles,
			self.shafts
		).matrixRotate(1L)
	}

	tieupRecord { :self |
		self.weavingRecord.at('TIEUP')
	}

	treadles { :self |
		self.weaving.at('Treadles').L
	}

	treadlingMatrix { :self |
		let r = self.treadlingRecord;
		let m = r.size;
		let n = self.treadles;
		r.weavingInformationFileRecordToMatrix(m, n)
	}

	treadlingRecord { :self |
		self.weavingRecord.at('TREADLING')
	}

	warp { :self |
		self.weavingRecord.at('WARP')
	}

	warpThreads { :self |
		self.warp.at('Threads').L
	}

	weaving { :self |
		self.weavingRecord.at('WEAVING')
	}

	weft { :self |
		self.weavingRecord.at('WEFT')
	}

	weftThreads { :self |
		self.weft.at('Threads').L
	}

}

+Record {

	WeavingInformationFile { :self |
		uncheckedWeavingInformationFile(self)
	}

}

+String {

	WeavingInformationFile { :self |
		WeavingInformationFile(
			self.parseIni
		)
	}

}

+String {

	parseWeavingInformationFileIntegerList { :self |
		self
		.splitOn(',')
		.reject(isEmpty/1)
		.collect(parseDecimalInteger/1)
	}

}

+[Float, Integer] {

	parseWeavingInformationFileIntegerList { :self |
		self.isZero.if {
			[]
		} {
			[self.L]
		}
	}

}

+Record {

	weavingInformationFileRecordToMatrix { :self :rowCount :columnCount |
		let p = self.keys.collect(parseDecimalInteger/1);
		let q = self.values.collect(parseWeavingInformationFileIntegerList/1);
		let matrix = [rowCount, columnCount].zeroMatrix;
		1L.toDo(p.size) { :i |
			let r = p[i];
			q[i].do { :j |
				matrix[r][j] := 1L
			}
		};
		matrix
	}

}
