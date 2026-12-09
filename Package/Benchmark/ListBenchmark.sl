ListElement : [Object] {

	| value next |

	isShorterThan { :self :other |
		let x = self;
		let y = other;
		withReturn { :return/1 |
			{
				y.isNil
			}.whileFalse {
				x.isNil.ifTrue {
					true.return
				};
				x := x.next;
				y := y.next
			};
			false
		}
	}

	length { :self |
		self.next.isNil.if {
			1L
		} {
			1L + self.next.length
		}
	}

	talkWith { :self :y :z |
		y.isShorterThan(self).if {
			talkWith(
				talkWith(self.next, y, z),
				talkWith(y.next, z, self),
				talkWith(z.next, self, y)
			)
		} {
			z
		}
	}

}

+Integer {

	ListElement { :self |
		newListElement().initializeSlots(self, nil)
	}

	makeList { :self |
		(self = 0L).if {
			nil
		} {
			let e = ListElement(self);
			e.next := makeList(self - 1L);
			e
		}
	}

}

+Void {

	listBenchmark {
		talkWith(
			makeList(15L),
			makeList(10L),
			makeList(6L)
		)
	}

}
