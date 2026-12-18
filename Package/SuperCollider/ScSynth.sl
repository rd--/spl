/* Requires: Ugen */

ScSynth! : [Object] {

	addOscListener { :self :address :onMessage |
		<primitive:
		_self.addOscListener(
			_address,
			_onMessage
		);
		>
		onMessage
	}

	connect { :self |
		<primitive:
		return _self.connect();
		>
	}

	isConnected { :self |
		<primitive:
		return _self.isConnected();
		>
	}

	mainOrientation { :self |
		system.preference(
			[
				'ScSynth'
				'Outputs'
				'Main'
				'FrontIsVertex'
			],
			false
		).if {
			0.0
		} {
			0.5
		}
	}

	mainOutputs { :self |
		system.preference(
			[
				'ScSynth'
				'Outputs'
				'Main'
				'NumberOfChannels'
			],
			2
		)
	}

	options { :self |
		<primitive:
		return _self.options;
		>
	}

	oscListeners { :self |
		<primitive:
		return _self.oscListeners;
		>
	}

	pseudoSlotNameList { :self |
		['options', 'oscListeners', 'readyState', 'status', 'useIoUgens']
	}

	readyState { :self |
		<primitive:
		return _self.readyState;
		>
	}

	removeOscListener { :self :address :onMessage/1 |
		<primitive:
		_self.removeOscListener(_address, _onMessage_1);
		>
		onMessage/1
	}

	reset { :self |
		<primitive:
		return _self.reset();
		>
	}

	sendOsc { :self :oscPacket |
		<primitive:
		return _self.sendOsc(_encodeRecord_1(_oscPacket));
		>
	}

	setControl { :self :index :value |
		self.sendOsc(OscMessage('/c_set', [index, value]))
	}

	status { :self |
		<primitive:
		return _self.status;
		>
	}

	useIoUgens { :self |
		<primitive:
		return _self.useIoUgens;
		>
	}

	useWebSocket { :self :address |
		<primitive:
		return sc.scSynthUseWebSocket(_self, _address);
		>
	}

}

+System {

	scSynth { :self |
		<primitive:
		return globalScSynth;
		>
	}

}

+[List, Ugen] {

	<! { :self :aUgen |
		(
			aUgen.isUgen & {
				aUgen.scUgen.numberOfChannels = 0
			}
		).if {
			self.multipleRootGraph(aUgen)
		} {
			firstArg(self, aUgen)
		}
	}

	drawUgenGraph { :self |
		let scSynDefFileName = '/tmp/splDraw.scsyndef';
		self.writeScSynDefFile(
			'Anonymous',
			scSynDefFileName
		);
		system.systemCommand(
			'hsc3-dot',
			[
				'scsyndef-draw',
				scSynDefFileName
			]
		)
	}

	isOutputSignal { :self |
		<primitive:
		return sc.isOutputSignal(_self);
		>
	}

	kr { :aUgen |
		<primitive:
		return sc.kr(_aUgen);
		>
	}

	multipleRootGraph { :self :aUgen |
		<primitive:
		return sc.multipleRootGraph(_self, _aUgen);
		>
	}

	play { :self |
		self.playAt(system.sessionTime)
	}

	playAt { :self :sessionTimeInSeconds |
		self.isOutputSignal.if {
			let latency = 0.2; /* Preferences */
			self.uncheckedPlayAt(sessionTimeInSeconds + latency)
		} {
			'playAt: not ouput signal?'.error
		}
	}

	print { :self |
		<primitive:
		return sc.prettyPrintSyndefOf(_self);
		>
	}

	renderSoundFile { :self :fileName :duration |
		let scSynDefFileName = '/tmp/renderSoundFile.scsyndef';
		let numberOfChannels = self.isCollection.if {
			self.size
		} {
			1
		};
		self.writeScSynDefFile(
			'Anonymous',
			scSynDefFileName
		);
		self.error('not implemented')
	}

	soundPlot { :self :duration |
		let scSynDefFileName = '/tmp/splPlot.scsyndef';
		let numberOfChannels = self.isCollection.if {
			self.size
		} {
			1
		};
		self.writeScSynDefFile(
			'Anonymous',
			scSynDefFileName
		);
		system.systemCommand(
			'hsc3-plot',
			[
				'scsyndef',
				scSynDefFileName,
				numberOfChannels.printString,
				duration.printString
			]
		)
	}

	uncheckedPlayAt { :self :sessionTimeInSeconds |
		<primitive:
		globalScSynth.playUgenAt(
			_self,
			_busOffset_1(_self),
			-1,
			1,
			[],
			_sessionTimeInSeconds
		);
		>
	}

	writeScSynDefFile { :self :scSynDefName :scSynDefFileName |
		let graphDef = scSynDefName.encodeUgenAt(self.busOffset, self);
		system.writeBinaryFile(scSynDefFileName, graphDef)
	}

}

+Record {

	localControls { :self |
		<primitive:	/* (Record) -> Record */
		const p1 = _self;
		return sc.localControls(p1);
		>
	}

}

+Function {

	overlapTexture { :self :sustainTime :transitionTime :overlap |
		self.overlapTextureList(sustainTime, transitionTime, overlap)
	}

	overlapTextureList { :self :sustainTime :transitionTime :overlap |
		<primitive:
		return sc.OverlapTextureArray(_self, _sustainTime, _transitionTime, _overlap);
		>
	}

	xFadeTexture { :self :sustainTime :transitionTime |
		<primitive:
		return sc.XFadeTexture(_self, _sustainTime, _transitionTime);
		>
	}

}

+String {

	sfAcquire { :self :numberOfChannels :channelIndices |
		<primitive:
		return sc.SfAcquire(_self, _numberOfChannels, _channelIndices);
		>
	}

	sfAcquire1 { :self :numberOfChannels :channelIndex |
		sfAcquire(self, numberOfChannels, [channelIndex]).first
	}

	sfAcquireMono { :self |
		sfAcquire(self, 1, [1]).first
	}

	sfAcquireStereo { :self |
		sfAcquire(self, 2, [1, 2])
	}

}

+List {

	localBuf { :self |
		self.atVectorOrElementwise { :v |
			Float(v).uncheckedLocalBuf
		}
	}

	uncheckedLocalBuf { :self |
		<primitive:
		return sc.asLocalBuf(_self);
		>
	}

}

+Function {

	!> { :self :anInteger |
		mix(self ! anInteger)
	}

	!^ { :self :anInteger |
		splay(self ! anInteger)
	}

}
