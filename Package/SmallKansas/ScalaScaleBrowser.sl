+SmallKansas {

	ScalaScaleBrowser { :self :scalaModenam |
		let sizes = scalaModenam.collect(
			size/1
		).unique(==).collect(
			integerString/1
		);
		let selectedSize = nil;
		let selectedTuningSize = nil;
		self.ColumnBrowser(
			'Scala Scale Browser',
			'text/plain',
			false, true, [1, 1, 4], nil
		) { :unusedDetail |
			nil
		} { :browser :path |
			path.size.caseOf(
				[
					0L -> {
						browser.setStatus('Size/TuningSize/Name');
						sizes
					},
					1L -> {
						browser.setStatus('Size = ' ++ path[1L]);
						selectedSize := path[1L].parseDecimalInteger;
						scalaModenam.select { :each |
							each.size = selectedSize
						}.collect { :each |
							each.tuningSize
						}.copyWithoutIdenticalElements.sort.collect(integerString/1)
					},
					2L -> {
						browser.setStatus(
							[
								'Size = ', path[1L], ', ',
								'TuningSize = ', path[2L]
							].stringJoin
						);
						selectedTuningSize := path[2L].parseDecimalInteger;
						scalaModenam.select { :each |
							each.size = selectedSize & {
								each.tuningSize = selectedTuningSize
							}
						}.collect(description/1)
					},
					3L -> {
						let modenam = scalaModenam.detect { :each |
							each.description = path[3L]
						};
						browser.setStatus(path[3L]);
						[
							modenam.printString,
							modenam.tuningIndices.printString
						].unlines
					}
				]
			)
		}
	}

}

ScalaScaleBrowser : [Object, SmallKansan] {

	openIn { :self :smallKansas :event |
		system.requestLibraryItem(
			'ScalaScaleArchive'
		).then { :answer |
			smallKansas.addFrame(
				smallKansas.ScalaScaleBrowser(answer),
				event
			)
		}
	}

}
