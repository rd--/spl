SoundFile! : [Object, Equal] {

	allocSendMessage { :self :bufferNumber |
		<primitive:
		const p1 = _self;
		const p2 = _bufferNumber;
		sc.b_allocMemcpyFloat32Array(
			p2,
			p1.numberOfFrames,
			p1.numberOfChannels,
			p1.sampleRate,
			p1.interleavedData
		);
		>
		nil
	}

	channelData { :self :index |
		<primitive:	/* (SoundFile, Integer) -> Float32Array */
		const p1 = _self;
		const p2 = _index;
		const zeroIndex = Number(p2) - 1.0;
		return p1.channelData(zeroIndex);
		>
	}

	interleavedData { :self |
		<primitive:	/* (SoundFile) -> Float32Array */
		const p1 = _self;
		return p1.interleavedData;
		>
	}

	numberOfChannels { :self |
		<primitive:	/* (SoundFile) -> Integer */
		const p1 = _self;
		return BigInt(p1.numberOfChannels);
		>
	}

	numberOfFrames { :self |
		<primitive:	/* (SoundFile) -> Integer */
		const p1 = _self;
		return BigInt(p1.numberOfFrames);
		>
	}

	pseudoSlotNameList { :self |
		['interleavedData', 'numberOfChannels', 'numberOfFrames', 'sampleRate', 'url']
	}

	sampleRate { :self |
		<primitive:	/* (SoundFile) -> Float */
		const p1 = _self;
		return p1.sampleRate;
		>
	}

	url { :self |
		<primitive:	/* (SoundFile) -> Url */
		const p1 = _self;
		return p1.url;
		>
	}

}

+ArrayBuffer {

	SoundFile { :self :url |
		<primitive:	/* (ArrayBuffer) -> SoundFile */
		const p1 = _self;
		const p2 = _url;
		return sc.arrayBufferToSoundFile(p2, p1);
		>
	}

}

+Float32Array {

	SoundFile { :interleavedData :numberOfChannels :numberOfFrames :sampleRate :urlOrNil |
		<primitive:	/* (Float32Array, Integer, Integer, Float, Url|Nil) -> SoundFile */
		const p1 = _interleavedData;
		const p2 = _numberOfChannels;
		const p3 = _numberOfFrames;
		const p4 = _sampleRate;
		const p5 = _urlOrNil;
		return new sc.SoundFile(p1, Number(p2), Number(p3), p4, p5);
		>
	}

}

+@Url {

	SoundFile { :self |
		<primitive:	/* (Url) -> SoundFile */
		const p1 = _self;
		return sc.fetchSoundFile(p1);
		>
	}

}
