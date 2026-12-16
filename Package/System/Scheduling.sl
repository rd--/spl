+Function {

	scheduleAfter { :self/0 :delay Float |
		self/0.uncheckedScheduleAfter(delay)
	}

	scheduleAfterWith { :self/1 :delay Float :anObject |
		self/1.uncheckedScheduleAfterWith(delay, anObject)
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
		const p1 = _self_0;
		const p2 = _delay;
		return setInterval(p1, p2 * 1000.0);
		>
	}

	uncheckedScheduleAfter { :self/0 :delay |
		<primitive:
		const p1 = _self_0;
		const p2 = _delay;
		return setTimeout(p1, p2 * 1000.0);
		>
	}

	uncheckedScheduleAfterWith { :self/1 :delay :anObject |
		<primitive:
		const p1 = _self_1;
		const p2 = _delay;
		const p3 = _anObject;
		return setTimeout(p1, p2 * 1000.0, p3);
		>
	}

}

+Float {

	cancel { :self |
		<primitive:
		const p1 = _self;
		clearTimeout(p1);
		>
		nil
	}

}

Timeout! : [Object] {

	cancel { :self |
		<primitive:
		const p1 = _self;
		clearTimeout(p1);
		>
		nil
	}

}
