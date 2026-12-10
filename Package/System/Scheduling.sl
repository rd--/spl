+Function {

	scheduleAfter { :self/0 :delay |
		<primitive:
		return setTimeout(
			_self_0,
			sl.jsIntegerOrFloatToFloat(
				_delay
			) * 1000.0
		);
		>
	}

	scheduleAfterWith { :self/1 :delay :anObject |
		<primitive:
		sl.assertIsNumber(_delay);
		return setTimeout(
			_self_1,
			sl.jsIntegerOrFloatToFloat(
				_delay
			) * 1000.0,
			_anObject
		);
		>
	}

	scheduleAt { :self :time |
		let t0 = system.absoluteTime;
		self.scheduleAfter(time - t0)
	}

	scheduleAtWith { :self :time :anObject |
		let t0 = system.absoluteTime;
		self.scheduleAfterWith(
			time - t0,
			anObject
		)
	}

	scheduleEvery { :self/0 :delay |
		<primitive:
		return setInterval(
			_self_0,
			sl.jsIntegerOrFloatToFloat(
				_delay
			) * 1000.0
		);
		>
	}

}

+Float {

	cancel { :self |
		<primitive:
		clearTimeout(_self);
		>
		nil
	}

}

Timeout! : [Object] {

	cancel { :self |
		<primitive:
		clearTimeout(_self);
		>
		nil
	}

}
