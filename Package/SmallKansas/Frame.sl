/* Requires: SmallKansas */

Frame : [Object, UserEventTarget] {

	| smallKansas framePane titlePane closeButton menuButton titleText inMove x y x0 y0 subject eventListeners |

	bringToFront { :self |
		self.zIndex := self.smallKansas.zIndices.max + 1L
	}

	close { :self |
		self.dispatchEvent(Event('close'));
		self.smallKansas.removeFrame(self)
	}

	colourMutate! { :self :aColour |
		self.framePane.style.setProperty('background-color', aColour.hexTriplet, '')
	}

	createElements { :self |
		self.framePane := 'div'.createElement(
			(
				class: [
					'framePane',
					self.subject.typeName,
					self.subject.name
				].unwords
			)
		);
		self.titlePane := 'div'.createElement(
			(
				class: 'titlePane'
			)
		);
		self.closeButton := 'span'.createElement(
			(
				class: 'closeButton'
			)
		);
		self.titleText := 'span'.createElement(
			(
				class: 'titleText'
			)
		);
		self.menuButton := 'span'.createElement(
			(
				class: 'menuButton'
			)
		);
		self.titlePane.appendChildren(
			[
				self.closeButton,
				self.titleText,
				self.menuButton
			]
		);
		self.framePane.appendChildren(
			[
				self.titlePane,
				self.subject.outerElement
			]
		);
		self.closeButton.textContent := '×';
		self.menuButton.textContent := '☰';
		self.inMove := false
	}

	fontMutate! { :self :fontName |
		self.framePane.style.setProperty('--font-family', fontName, '')
	}

	fontSizeMutate! { :self :fontSize |
		self.framePane.style.setProperty('--font-size', fontSize, '')
	}

	initialize! { :self :smallKansas :subject |
		self.smallKansas := smallKansas;
		self.subject := subject;
		self.createElements;
		self.setEventHandlers;
		self.title := subject.title;
		self.eventListeners := Record();
		self
	}

	menuItems { :self |
		[
			MenuItem('Help', nil) { :event |
				self.smallKansas.helpFor(self.subject.name, event)
			},
			MenuItem('Colour Chooser', nil) { :event |
				self.smallKansas.colourChooserOn(self, event)
			},
			MenuItem('Font Menu', nil) { :event |
				self.smallKansas.fontMenuOn(self, true, event)
			},
			MenuItem('Font Size Menu', nil) { :event |
				self.smallKansas.fontSizeMenuOn(self, true, event)
			}
		]
	}

	moveTo { :self :x :y |
		self.x := x;
		self.y := y;
		self.framePane.style.setProperty('left', x.printString ++ 'px', '');
		self.framePane.style.setProperty('top', y.printString ++ 'px', '')
	}

	onClose { :self :aFunction/1 |
		self.addEventListener('close', aFunction/1);
		self
	}

	outerElement { :self |
		self.framePane
	}

	setEventHandlers { :self |
		let pointerBegin = { :event |
			let titleRect = event.target.getBoundingClientRect;
			event.stopPropagationAndPreventDefault;
			self.bringToFront;
			event.target.setPointerCapture(event.pointerId);
			self.inMove := true;
			self.x0 := event.x - titleRect.x;
			self.y0 := event.y - titleRect.y
		};
		let pointerMove = { :event |
			self.inMove.ifTrue {
				self.moveTo(
					event.x - self.x0,
					event.y- self.y0
				)
			}
		};
		let pointerEnd = { :event |
			event.target.releasePointerCapture(event.pointerId);
			self.inMove := false
		};
		self.closeButton.addEventListener('click') { :event |
			self.close
		};
		self.menuButton.addEventListener('click') { :event |
			self.smallKansas.menu('Frame Menu', self.subject.frameMenuItems ++ self.menuItems, true, event)
		};
		self.titlePane.addEventListener('contextmenu') { :event |
			/* ... */
		};
		self.titlePane.addEventListener('pointerdown', pointerBegin/1);
		self.titlePane.addEventListener('pointermove', pointerMove/1, (capture: true, passive: true));
		self.titlePane.addEventListener('pointercancel', pointerEnd/1);
		self.titlePane.addEventListener('pointerup', pointerEnd/1);
		self.titlePane.addEventListener('pointerout', pointerEnd/1);
		self.framePane.addEventListener('keydown') { :event |
			event.ctrlKey.ifTrue {
				(event.key = 'Escape').ifTrue {
					self.close
				}
			}
		}

	}

	title { :self |
		self.titleText.textContent
	}

	titleMutate! { :self :aString |
		self.titleText.textContent := aString
	}

	zIndex { :self |
		self.framePane.style.getPropertyValue('z-index').parseDecimalInteger
	}

	zIndexMutate! { :self :anInteger |
		self.framePane.style.setProperty('z-index', anInteger.integerString, '')
	}

}

+SmallKansas {

	Frame { :self :subject |
		newFrame().initialize!(self, subject)
	}

}
