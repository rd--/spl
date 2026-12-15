/* Requires: ByteArray */

OscParameter : [Object, Store] {

	| typeLetter value | <String>

	[OscParameter, identity] { :self |
		self
	}

	encodeRecord { :self |
		(
			type: self.typeLetter,
			value: self.value
		)
	}

}

+ByteArray {

	[OscParameter, byteArrayToOscParameter]  { :self |
		OscParameter('b', self)
	}

}

+Float {

	[OscParameter, floatToOscParameter] { :self |
		OscParameter('f', self)
	}

}

+Integer {

	[OscParameter, integerToOscParameter] { :self |
		OscParameter('i', SmallInteger(self))
	}

}

+String {

	[OscParameter, stringToOscParameter] { :self |
		OscParameter('s', self)
	}

	OscParameter { :self :anObject |
		self.caseOf(
			[
				'b' -> {
					uncheckedOscParameter(self, ByteArray(anObject))
				},
				'f' -> {
					uncheckedOscParameter(self, Float(anObject))
				},
				'i' -> {
					uncheckedOscParameter(self, SmallInteger(anObject))
				},
				's' -> {
					uncheckedOscParameter(self, String(anObject))
				}
			]
		)
	}

}

OscMessage : [Object, Store] {

	| address parameterList | <String>

	encode { :self |
		self.encodeRecord.basicEncodeOscMessage
	}

	encodeRecord { :self |
		(
			address: self.address,
			args: self.parameterList.collect(encodeRecord/1)
		)
	}

}

+String {

	OscMessage { :self :parameterList |
		uncheckedOscMessage(
			self,
			parameterList.collect(
				OscParameter/1
			)
		)
	}

}

OscBundle : [Object, Store] {

	| time messageList | <Float>

	encode { :self |
		self.encodeRecord.basicEncodeOscBundle
	}

	encodeRecord { :self |
		(
			timeTag: (native: self.time * 1000),
			packets: self.messageList.collect(encodeRecord/1)
		)
	}

}

+Float {

	OscBundle { :self :messageList |
		uncheckedOscBundle(self, messageList)
	}

}

+Record {

	basicEncodeOscBundle { :self |
		<primitive:
		return osc.writeBundle(_self, { metadata: true });
		>
	}

	basicEncodeOscMessage { :self |
		<primitive:
		return osc.writeMessage(_self, { metadata: true });
		>
	}

}
