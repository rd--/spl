/* Requires: Clock Ugen */

TextureProgram : [Object] {

	| soundFunction envelopeFunction delayTimeFunction | <Function>

	play { :self |
		{ :currentTime |
			self.envelopeFunction.unaryApply(
				self.soundFunction.nullaryApply
			).playAt(currentTime);
			self.delayTimeFunction.nullaryApply
		}.schedule
	}

}

+Function {

	TextureProgram { :soundFunction/0 :envelopeFunction/1 :delayTime/0 |
		uncheckedTextureProgram(
			soundFunction/0,
			envelopeFunction/1,
			delayTime/0
		)
	}

}

+[List, Float, Ugen] {

	withOverlapEnvelope { :aUgen :sustainTime :transitionTime |
		let env = Env(
			[0.0, 1.0, 1.0, 0.0],
			[transitionTime, sustainTime, transitionTime],
			'sin',
			nil,
			nil,
			0.0
		);
		let amp = envGen(1.0, 1.0, 0.0, 1.0, 2.0, env);
		out(0.0, aUgen * amp)
	}

}

+Function {

	overlapTextureProgram { :soundFunction/0 :sustainTime :transitionTime :overlap |
		let delayTime = (sustainTime + (transitionTime * 2.0)) / overlap;
		let envelopeFunction = { :sound |
			sound.withOverlapEnvelope(
				sustainTime,
				transitionTime
			)
		};
		TextureProgram(soundFunction/0, envelopeFunction/1, { delayTime })
	}

	playEvery { :self/1 :delayTime/0 :aClock |
		{ :currentTime :nextDelay |
			self(nextDelay).playAt(currentTime)
		}.repeatEvery(delayTime/0, aClock)
	}

	playEvery { :self/1 :delayTime/0 |
		playEvery(self/1, delayTime/0, system.clock)
	}

	spawnTextureProgram { :soundFunction/0 :nextTime/0 |
		TextureProgram(soundFunction/0, identity/1, nextTime/0)
	}

	xFadeTextureProgram { :soundFunction/0 :sustainTime :transitionTime |
		overlapTextureProgram(soundFunction/0, sustainTime, transitionTime, 2)
	}

}

+@At {

	collectTextureProgram { :self :soundFunction/1 :delayTime/0 |
		let index = 1L;
		let endIndex = self.size;
		self.isEmpty.if {
			self.error('collectTextureProgram: empty collection')
		} {
			TextureProgram(
				{
					let answer = soundFunction(self[index]);
					index := index + 1L;
					answer
				},
				identity/1,
				{
					(index > endIndex).if {
						nil
					} {
						delayTime()
					}
				}
			)
		}
	}

}
