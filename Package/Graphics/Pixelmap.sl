Pixelmap : [Object] {

	| pixelArray | <List>

	drawing { :self |
		self
	}

	encodePpm { :self :maxDepth |
		let [rowCount, columnCount, pixelCount] = self.pixelArray.shape;
		let header = [
			'P3',
			'% %'.format([columnCount, rowCount]),
			maxDepth.integerString
		];
		let rows = self.pixelArray.collect { :each |
			each.collect { :pixel |
				let pixelData = pixel.isValidRgb.if {
					(pixel.first(3) * maxDepth).round
				} {
					[maxDepth, maxDepth, maxDepth]
				};
				pixelData.collect(concisePrintString/1).unwords
			}.unwords
		};
		(header ++ rows).unlines
	}

	height { :self |
		self.pixelArray.size
	}

	show { :self |
		let pngFileName = '/tmp/image.png';
		self.writePng(pngFileName);
		system.systemCommand('chromium', [pngFileName])
	}

	width { :self |
		self.pixelArray.anyOne.size
	}

	writePng { :self :fileName |
		let ppmFileName = '/tmp/image.ppm';
		self.writePpm(ppmFileName);
		system.systemCommand('convert', [ppmFileName, '-transparent', 'white', '-strip', fileName])
	}

	writePpm { :self :fileName |
		system.writeTextFile(
			fileName,
			self.encodePpm(255L)
		)
	}

}

+List {

	Pixelmap { :self |
		self.isArray.if {
			uncheckedPixelmap(self)
		} {
			self.error('Pixelmap: not array')
		}
	}

}

+Float {

	constantPixelmap { :self :shape |
		shape.constantArray(
			[self, self, self]
		).Pixelmap
	}

}

+List {

	constantPixelmap { :self :shape |
		shape.constantArray(
			self
		).Pixelmap
	}

}

+RgbColour {

	constantPixelmap { :self :shape |
		self.rgb.constantPixelmap(shape)
	}

}
