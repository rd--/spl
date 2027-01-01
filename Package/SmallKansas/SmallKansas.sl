/* Requires: DocumentObjectModel Duration Set */

@SmallKansan {

	openIn { :self :smallKansas :event |
		self.typeResponsibility('@SmallKansan>>openIn')
	}

}

SmallKansas : [Object, Cache] {

	| container frameSet cache history where |

	addFrame { :self :subject :event |
		let frame = Frame(self, subject);
		subject.frame := frame;
		frame.zIndex := self.zIndices.max + 1;
		event.ifNotNil {
			frame.moveTo(event.x, event.y)
		};
		self.frameSet.uncheckedInclude!(frame);
		self.container.appendChild(frame.outerElement);
		frame
	}

	addFrameWithAnimator { :self :subject :event :delay Float :aFunction/0 |
		let timerId = aFunction/0.scheduleEvery(delay);
		let frame = self.addFrame(subject, event);
		frame.addEventListener('close') { :unusedEvent |
			timerId.cancel
		};
		frame
	}

	browserOn { :self :name :event |
		system.isTypeName(name).if {
			self.addFrame(self.TypeBrowser.setPath([name]), event)
		} {
			system.isTraitName(name).if {
				self.addFrame(self.TraitBrowser.setPath([name]), event)
			} {
				self.warning('browserOn: not type or trait: ' ++ name)
			}
		}
	}

	colourMutate! { :self :aColour |
		self.container.style.setProperty('background-color', aColour.hexTriplet, '')
	}

	dialog { :self :subject :event |
		let dialog = 'dialog'.createElement;
		dialog.appendChild(subject.outerElement);
		dialog.style.setProperty('left', event.x.printString ++ 'px', '');
		dialog.style.setProperty('top', event.y.printString ++ 'px', '');
		self.container.appendChild(dialog);
		subject.dialog(dialog);
		dialog.showModal;
		dialog
	}

	evaluate { :self :aString :event |
		self.history.add!(aString);
		system.evaluateNotifying(aString) { :err |
			self.inspectorOn(err, event);
			err
		}
	}

	font { :self |
		self.container.style.getPropertyValue('--font-family')
	}

	fontMenuEntriesOn { :self :subject |
		[
			'APL 333' -> 'APL333',
			'APL 385' -> 'APL385 Unicode',
			'Computer Modern' -> 'Computer Modern',
			'Euler' -> 'Neo Euler',
			'Los Altos' -> 'Los Altos',
			'Monaco' -> 'Monaco',
			'Parc Place' -> 'Parc Place',
			'Virtue' -> 'Virtue'
		].collect { :fontName |
			MenuItem(fontName.key, nil) { :unusedEvent |
				subject.font := fontName.value
			}
		}
	}

	fontMenuOn { :self :subject :isTransient :event |
		self.menu('Font Menu', self.fontMenuEntriesOn(subject), isTransient, event)
	}

	fontMutate! { :self :fontName |
		self.container.style.setProperty('--font-family', fontName, '')
	}

	fontSizeMenuEntriesOn { :self :subject |
		['8pt', '10pt', '12pt', '16pt', '20pt', '24pt', '32pt'].collect { :fontSize |
			MenuItem(fontSize, nil) { :unusedEvent |
				subject.fontSize := fontSize
			}
		}
	}

	fontSizeMenuOn { :self :subject :isTransient :event |
		self.menu(
			'Font Size Menu',
			self.fontSizeMenuEntriesOn(subject),
			isTransient,
			event
		)
	}

	fontSizeMutate! { :self :fontSize |
		self.container.style.setProperty('--font-size', fontSize, '')
	}

	implementorsOf { :self :subject :event |
		let bracketedSubject = '>>' ++ subject ++ '/';
		let methodSignatures = system.allMethods.collect(signature/1).select { :each |
			each.includesSubstring(bracketedSubject)
		}.copyWithoutIdenticalElements.sort;
		self.addFrame(self.MethodSignatureBrowser(methodSignatures, false), event)
	}

	initialize! { :self |
		self.container := 'smallKansas'.getElementById;
		self.frameSet := IdentitySet();
		self.cache := Record();
		self.history := [];
		self.container.addEventListener('contextmenu') { :event |
			(event.target == self.container).ifTrue {
				event.preventDefault;
				self.WorldMenu(true, event)
			}
		};
		self
	}

	midiAccess { :self |
		self.whenCached('midiAccess') {
			system.window.navigator.requestMidiAccess
		}
	}

	referencesTo { :self :subject :event |
		self.addFrame(
			self.MethodSignatureBrowser(
				system.methodSourceCodeSearch(subject).collect(signature/1),
				false
			),
			event
		)
	}

	removeFrame { :self :frame |
		frame.outerElement.remove;
		self.frameSet.remove!(frame)
	}

	withMidiAccess { :self :aFunction/1 |
		self.midiAccess.thenElse { :midiAccess |
			aFunction(midiAccess)
		} { :message |
			self.warning('withMidiAccess: no midiAccess: ' + message)
		}
	}

	zIndices { :self |
		self.frameSet.isEmpty.if {
			[0]
		} {
			self.frameSet.collect(zIndex/1)
		}
	}

}

+Void {

	SmallKansas {
		newSmallKansas().initialize!
	}

}

+System {

	smallKansans { :self |
		self.traitTypes('@SmallKansan').collect { :each |
			system.typeLookup(each)
		}
	}

	smallKansas { :self |
		self.cached('smallKansas') {
			SmallKansas()
		}
	}

}
