Date! : [Object, Store, Equal, Compare] {

	Date { :self |
		self
	}

	DateAndTime { :self |
		DateAndTime(self.absoluteTime)
	}

	Time { :self |
		Time(self.absoluteTime)
	}

	TimeStamp { :self |
		TimeStamp(self.absoluteTime)
	}

	absoluteTime { :self |
		<primitive:
		const p1 = sl.primitiveValue(_self);
		return _Float(p1.getTime() / 1000.0);
		>
	}

	components { :self |
		[
			self.year,
			self.month,
			self.dayOfMonth
		]
	}

	dateString { :self |
		[
			self.year.concisePrintString,
			self.month.concisePrintString.padLeft([2L], '0'),
			self.dayOfMonth.concisePrintString.padLeft([2L], '0')
		].stringJoin('-')
	}

	dayOfMonth { :self |
		<primitive:
		const p1 = sl.primitiveValue(_self);
		return _Integer(BigInt(p1.getUTCDate()));
		>
	}

	dayOfWeek { :self |
		<primitive:
		const p1 = sl.primitiveValue(_self);
		return _Integer(BigInt(p1.getUTCDay() + 1.0));
		>
	}

	dayOfYear { :self |
		let y = self.year;
		let m = self.month;
		let d = self.dayOfMonth;
		let t1 = Date(y, m, d).absoluteTime;
		let t2 = Date(y, 1, 1).absoluteTime;
		(t1 - t2) / (24 * 60 * 60) + 1
	}

	isEqualBy { :self :anObject :aFunction/2 |
		anObject.isDate & {
			aFunction(self.absoluteTime, anObject.absoluteTime)
		}
	}

	[isLess, <] { :self :aDate |
		isLessOn(self, aDate, absoluteTime/1)
	}

	julianDate { :self |
		self.julianDay.julianDayToJulian
	}

	julianDay { :self |
		gregorianToJulianDay(
			self.year,
			self.month,
			self.dayOfMonth
		)
	}

	month { :self |
		<primitive:
		const p1 = sl.primitiveValue(_self);
		return _Integer(BigInt(p1.getUTCMonth() + 1.0));
		>
	}

	ordinalDateString { :self |
		[
			self.year.concisePrintString,
			self.dayOfYear.concisePrintString.padLeft([3], '0')
		].stringJoin('-')
	}

	storeString { :self |
		'Date(%, %, %)'.format(
			[
				self.year,
				self.month,
				self.dayOfMonth
			]
		)
	}

	year { :self |
		<primitive:
		const p1 = sl.primitiveValue(_self);
		return _Integer(BigInt(p1.getUTCFullYear()));
		>
	}

}

+[Float, @ImplicitFloat] {

	[Date, absoluteTimeToDate] { :self Float |
		self.uncheckedDate
	}

	Date { :year :month :dayOfMonth |
		Date(
			[year, month, dayOfMonth]
		)
	}

	JulianDate { :year :month :day |
		julianToJulianDay(
			year,
			month,
			day
		).fromJulianDay
	}

	fromJulianDay { :self |
		let [year, month, day] = self.julianDayToGregorian;
		Date(year, month, day.ceiling)
	}

}

+Float {

	uncheckedDate { :secondsFromEpoch |
		<primitive:
		const p1 = sl.primitiveValue(_secondsFromEpoch);
		return new Date(p1 * 1000.0); /* _Date */
		>
	}

	uncheckedDate { :year :month :dayOfMonth |
		<primitive:
		const p1 = sl.primitiveValue(_year);
		const p2 = sl.primitiveValue(_month);
		const p3 = sl.primitiveValue(_dayOfMonth);
		const d = new Date(
			Date.UTC(
				Number(p1),
				Number(p2) - 1.0,
				Number(p3),
				0.0,
				0.0,
				0.0,
				0.0
			)
		);
		d.setFullYear(Number(p1));
		return d; /* _Date */
		>
	}

}

+List {

	[Date, listToDate] { :self |
		self.atVectorOrElementwise { :each FloatVector |
			let [year, month, dayOfMonth] = each;
			uncheckedDate(year, month, dayOfMonth)
		}
	}

}

+String {

	isDateString { :self |
		self.matchesRegularExpression('^[0-9][0-9][0-9][0-9]-[0-9][0-9]-[0-9][0-9]$')
	}

	parseDate { :self :elseClause/0 |
		(
			self.size = 10L & {
				self.isDateString
			}
		).if {
			self.uncheckedParseDate
		} {
			elseClause()
		}
	}

	parseDate { :self |
		self.parseDate {
			self.error('parseDate: invalid size')
		}
	}

	uncheckedParseDate { :self |
		<primitive:
		const p1 = sl.primitiveValue(_self);
		return new Date(p1); /* _Date */
		>
	}

}

+System {

	currentDate { :unused |
		<primitive:
		return new Date();  /* _Date */
		>
	}

}

+[Float, Integer] {

	gregorianToJulianDay { :year Float :month Float :day Float |
		/* https://www.fourmilab.ch/documents/calendar/calendar.js */
		let gregorianEpoch = 1_721_425.5;
		(
			(gregorianEpoch - 1.0)
			+
			(365.0 * (year - 1.0))
			+
			floor((year - 1.0) / 4.0)
			+
			(0.0 - floor((year - 1.0) / 100.0))
			+
			floor((year - 1.0) / 400.0)
			+
			floor(
				(((367.0 * month) - 362.0) / 12.0)
				+
				(month <= 2.0).if {
					0.0
				} {
					year.isGregorianLeapYear.if { -1.0 } { -2.0 }
				}
				+
				day
			)
		).ceiling
	}

	isGregorianLeapYear { :year Float |
		/* https://www.fourmilab.ch/documents/calendar/calendar.js */
		(year % 4.0 = 0.0) & {
			(
				(year % 100.0 = 0.0) & {
					year % 400.0 != 0.0
				}
			).not
		}
	}

}

+[Integer, @SmallInteger] {

	julianDayToGregorian { :self Float |
		uncheckedJulianDayToGregorian(self).round
	}

	julianDayToJulian { :self Float |
		uncheckedJulianDayToJulian(self)
	}

	julianToJulianDay { :year Float :month Float :day Float |
		/* https://www.fourmilab.ch/documents/calendar/calendar.js */
		(month <= 2.0).ifTrue {
			year := year - 1.0;
			month := month + 12.0
		};
		(
			(
				floor((365.25 * (year + 4716.0)))
				+
				floor((30.6001 * (month + 1.0)))
				+
				day
			)
			-
			1524.5
		).ceiling
	}

}

+Float {

	uncheckedJulianDayToGregorian { :self |
		/* https://www.fourmilab.ch/documents/calendar/calendar.js */
		<primitive:
		const p1 = sl.primitiveValue(_self);
		let jd = p1;
		function mod(a, b) {
			return a - (b * Math.floor(a / b));
		}
		let wjd = Math.floor(jd - 0.5) + 0.5;
		let gregorianEpoch = 1721425.5;
		let depoch = wjd - gregorianEpoch;
		let quadricent = Math.floor(depoch / 146097.0);
		let dqc = mod(depoch, 146097.0);
		let cent = Math.floor(dqc / 36524.0);
		let dcent = mod(dqc, 36524.0);
		let quad = Math.floor(dcent / 1461.0);
		let dquad = mod(dcent, 1461.0);
		let yindex = Math.floor(dquad / 365.0);
		let year = (quadricent * 400.0) + (cent * 100.0) + (quad * 4.0) + yindex;
		if (!((cent == 4.0) || (yindex == 4.0))) {
			year++;
		}
		let yearday = wjd - Number(_gregorianToJulianDay_3(year, 1.0, 1.0));
		let leapadj = (
			(wjd < Number(_gregorianToJulianDay_3(year, 3.0, 1.0)))
			? 0.0
			: (_isGregorianLeapYear_1(year) ? 1.0 : 2.0)
		);
		let month = Math.floor((((yearday + leapadj) * 12.0) + 373.0) / 367.0);
		let day = (wjd - Number(_gregorianToJulianDay_3(year, month, 1.0))) + 1;
		return [year, month, day];
		>
	}

	uncheckedJulianDayToJulian { :self |
		/* https://www.fourmilab.ch/documents/calendar/calendar.js */
		<primitive:
		const p1 = sl.primitiveValue(_self);
		let td = p1 + 0.5;
		let z = Math.floor(td);
		let a = z;
		let b = a + 1524;
		let c = Math.floor((b - 122.1) / 365.25);
		let d = Math.floor(365.25 * c);
		let e = Math.floor((b - d) / 30.6001);
		let month = Math.floor((e < 14) ? (e - 1) : (e - 13));
		let year = Math.floor((month > 2) ? (c - 4716) : (c - 4715));
		let day = b - d - Math.floor(30.6001 * e);
		return [year, month, day];
		>
	}

}
