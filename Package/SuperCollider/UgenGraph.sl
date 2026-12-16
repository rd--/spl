UgenGraph! : [Object] {

	constantList { :self |
		<primitive:	/* UgenGraph -> Float[] */
		const p1 = _self;
		return p1.constantArray;
		>
	}

	controlList { :self |
		<primitive:/* UgenGraph -> LocalControl[] */
		const p1 = _self;
		return p1.controlArray;
		>
	}

	encode { :self |
		<primitive:	/* UgenGraph -> ByteArray */
		const p1 = _self;
		return sc.graphEncodeSyndef(p1);
		>
	}

	name { :self |
		<primitive:	/* UgenGraph -> String */
		const p1 = _self;
		return p1.name;
		>
	}

	pseudoSlotNameList { :self |
		['name', 'ugenList', 'constantList', 'controlList']
	}

	send { :self |
		let message = OscMessage('/d_recv', [self.encode]);
		system.scSynth.sendOsc(message)
	}

	ugenList { :self |
		<primitive:	/* UgenGraph -> Ugen[] */
		const p1 = _self;
		return p1.ugenArray;
		>
	}

}

+String {

	UgenGraph { :self :ugen |
		self.ugenGraphAt(
			ugen.busOffset,
			ugen
		)
	}

	ugenGraphAt { :self :bus :ugen |
		<primitive:
		const p1 = _self;
		const p2 = _bus;
		const p3 = _ugen;
		return sc.makeUgenGraph(p1, sc.wrapOut(p2, p3));
		>
	}

}
