UgenGraph! : [Object] {

	constantList { :self |
		<primitive:
		const p1 = sl.primitiveValue(_self);
		return sl.slFloatList(p1.constantArray);
		>
	}

	controlList { :self |
		<primitive:
		const p1 = sl.primitiveValue(_self);
		return p1.controlArray; /* _List _LocalControl */
		>
	}

	encode { :self |
		<primitive:
		const p1 = sl.primitiveValue(_self);
		return sc.graphEncodeSyndef(p1); /* _ByteArray */
		>
	}

	name { :self |
		<primitive:
		const p1 = sl.primitiveValue(_self);
		return _String(p1.name);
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
		<primitive:
		const p1 = sl.primitiveValue(_self);
		return p1.ugenArray; /* _List _Ugen */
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
		const p1 = sl.primitiveValue(_self);
		const p2 = sl.primitiveValue(_bus);
		const p3 = sl.primitiveValue(_ugen);
		return sc.makeUgenGraph(p1, sc.wrapOut(p2, p3)); /* _UgenGraph */
		>
	}

}
