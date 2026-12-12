+Function {

	scheduleAfter { :self/0 :delay Float |
		self/0.uncheckedScheduleAfter(delay)
	}

	uncheckedScheduleAfter { :self/0 :delay |
		<primitive:
		const a = sl.primitiveValue(_self_0);
		const b = sl.primitiveValue(_delay);
		return sl.slOpaqueObject(setTimeout(a, b * 1000.0), 'uncheckedScheduleAfter');
		>
	}

	scheduleAfterWith { :self/1 :delay Float :anObject |
		self/1.uncheckedScheduleAfterWith(delay, anObject)
	}

	uncheckedScheduleAfterWith { :self/1 :delay :anObject |
		<primitive:
		const a = sl.primitiveValue(_self_0);
		const b = sl.primitiveValue(_delay);
		const c = sl.primitiveValue(_anObject);
		return sl.slOpaqueObject(setTimeout(a, b * 1000.0, c), 'uncheckedScheduleAfterWith');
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
		const a = sl.primitiveValue(_self_0);
		const b = sl.primitiveValue(_delay);
		return sl.slOpaqueObject(setInterval(a, b * 1000.0), 'scheduleEvery');
		>
	}

}

+Float {

	cancel { :self |
		<primitive:
		const a = sl.primitiveValue(_self);
		clearTimeout(a);
		>
		nil
	}

}

Timeout! : [Object] {

	cancel { :self |
		<primitive:
		const a = sl.opaqueValue(_self);
		clearTimeout(a);
		>
		nil
	}

}
