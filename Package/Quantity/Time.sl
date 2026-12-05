@Time {

	inCentiseconds { :self |
		self.inSeconds * 10
	}

	inDays { :self |
		self.inHours / 24
	}

	inHours { :self |
		self.inMinutes / 60
	}

	inJulianYears { :self |
		self.inDays / 365.25
	}

	inMilliseconds { :self |
		self.inSeconds * 1000
	}

	inMinutes { :self |
		self.inSeconds / 60
	}

	[inSeconds, timeInSeconds] { :self |
		self.typeResponsibility('inSeconds')
	}

	inWeeks { :self |
		self.inDays / 7
	}

	timeString { :self |
		let seconds = self.inSeconds;
		(
			seconds >= 0 & {
				seconds < (24 * 60 * 60)
			}
		).if {
			let [h, m, s] = seconds.mixedRadixEncode([60 60]);
			'%:%:%.%'.format([
				h.integerString.padLeft([2], '0'),
				m.integerString.padLeft([2], '0'),
				s.truncate.integerString.padLeft([2], '0'),
				(s.fractionalPart * 1000).round.integerString.padLeft([3], '0')
			])
		} {
			self.error('timeString: invalid time')
		}
	}

}

+[Float, @ImplicitFloat] {

	Time { :self Float |
		Quantity(self, 'second')
	}

}

+String {

	isTimeString { :self |
		self.matchesRegularExpression('[0-9][0-9]:[0-9][0-9]:[0-9][0-9](.[0-9]+)?Z?$')
	}

	parseTime { :self :elseClause/0 |
		self.isTimeString.if {
			let [h, m, s] = self.splitOn(':');
			h := h.parseDecimalInteger;
			m := m.parseDecimalInteger;
			s := s.parseFloat;
			(
				h < 24L | {
					m < 60L | {
						s < 60L
					}
				}
			).if {
				Time((h * 60.0 * 60.0) + (m * 60.0) + s)
			} {
				elseClause()
			}
		} {
			elseClause()
		}
	}

	parseTime { :self |
		self.parseTime {
			self.error('parseTime: invalid input')
		}
	}
}

+[Float, @ImplicitFloat] {

	anomalisticMonths { :self |
		(self * 27.554551).days
	}

	anomalisticYears { :self |
		(self * 365.259636).days
	}

	centiseconds { :self |
		(self * 10.0).milliseconds
	}

	days { :self |
		(self * 24.0).hours
	}

	hours { :self |
		(self * 60.0).minutes
	}

	julianYears { :self |
		(self * 365.25).days
	}

	milliseconds { :self |
		(self / 1000.0).seconds
	}

	minutes { :self |
		(self * 60.0).seconds
	}

	siderealDays { :self |
		(self * 86164.0905).seconds
	}

	siderealMonths { :self |
		(self * 27.321661).days
	}

	siderealYears { :self |
		(self * 365.256363004).days
	}

	solarMonths { :self |
		(self * 27.321582).days
	}

	solarYears { :self |
		(self * 365.24219).days
	}

	synodicMonths { :self |
		(self * 29.53059).days
	}

	weeks { :self |
		(self * 7.0).days
	}

}
