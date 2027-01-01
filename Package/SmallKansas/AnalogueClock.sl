/* Requires: Date PolarCoordinates SmallKansas */

AnalogueClock : [Object, View, SmallKansan] {

	| clockPane hourHand minuteHand secondHand |

	createElements { :self |
		let svg = 'svg'.createSvgElement(
			(
				viewBox: '0 0 200 200',
				preserveAspectRatio: 'xMidYMid meet'
			)
		);
		let group = 'g'.createSvgElement(
			(
				transform: 'translate(100.0, 100.0) scale(1.0, -1.0)'
			)
		);
		self.clockPane := 'div'.createElement;
		self.hourHand := 'line'.createSvgElement(
			(
				x1: '0.0',
				y1: '0.0',
				x2: '0.0',
				y2: '50.0',
				stroke: 'cornflowerblue',
				'stroke-width': '2.0'
			)
		);
		self.minuteHand := 'line'.createSvgElement(
			(
				x1: '0.0',
				y1: '0.0',
				x2: '0.0',
				y2: '80.0',
				stroke: 'coral',
				'stroke-width': '2.0'
			)
		);
		self.secondHand := 'line'.createSvgElement(
			(
				x1: '0.0',
				y1: '0.0',
				x2: '0.0',
				y2: '80.0',
				stroke: 'darkseagreen'
			)
		);
		group.appendChildren(
			[
				'circle'.createSvgElement(
					(
						cx: '0.0',
						cy: '0.0',
						r: '90.0',
						fill: 'aquamarine'
					)
				),
				self.hourHand,
				self.minuteHand,
				self.secondHand
			]
		);
		group.appendChildren(
			[1L .. 12L].collect { :hour |
				let theta = hour - 3.0 / 12.0 * 2.0.pi;
				let point = PolarCoordinates([80.0, theta]);
				let text = 'text'.createSvgElement(
					(
						x: point.x,
						y: point.y,
						'font-size': '11pt',
						'text-anchor': 'middle',
						'dominant-baseline': 'middle',
						transform: 'scale(1.0, -1.0)'
					)
				);
				text.textContent := hour.integerString;
				text
			}
		);
		svg.appendChild(group);
		self.clockPane.appendChild(svg)
	}

	initialize! { :self |
		self.createElements;
		self.tick;
		self
	}

	moveHourHand { :self :fractionalHour |
		let theta = fractionalHour - 3.0 / 12.0 * 2.0.pi;
		self.hourHand.p2 := PolarCoordinates([55.0, theta.negate])
	}

	moveMinuteHand { :self :minute |
		let theta = minute - 15.0 / 60.0 * 2.0.pi;
		self.minuteHand.p2 := PolarCoordinates([80.0, theta.negate])
	}

	moveSecondHand { :self :second |
		let theta = second - 15.0 / 60.0 * 2.0.pi;
		self.secondHand.p2 := PolarCoordinates([85.0, theta.negate])
	}

	openIn { :self :smallKansas :event |
		smallKansas.addFrameWithAnimator(self, event, 1.0) {
			self.tick
		}
	}

	outerElement { :self |
		self.clockPane
	}

	tick { :self |
		let dateAndTime = DateAndTime(system.now);
		self.moveHourHand(dateAndTime.hour + (dateAndTime.minute / 60.0));
		self.moveMinuteHand(dateAndTime.minute);
		self.moveSecondHand(dateAndTime.wholeSecond)
	}

	title { :self |
		'Analogue Clock'
	}

}

+Void {

	AnalogueClock {
		newAnalogueClock().initialize!
	}

}
