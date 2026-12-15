/* Requires: ByteArray Float32Array Float64Array */

+[ByteArray, Float32Array, Float64Array] {

	BinaryLargeObject { :self :options |
		BinaryLargeObject([self], options)
	}

	BinaryLargeObject { :self |
		BinaryLargeObject([self], Record())
	}

	[List, arrayToList] { :self |
		List(self.size, nil).fillFrom!(self)
	}

	storeString { :self |
		self.storeStringUsing(storeString/1)
	}

	storeStringUsing { :self :aFunction/1 |
		'%(%)'.format(
			[
				self.typeName,
				List(self).storeStringUsing(storeString/1)
			]
		)
	}

}
