SoundFile! : [Object, Equal] {

	allocSendMessage { :self :bufferNumber |
		<primitive:
		const a = sl.primitiveValue(_self);
		const b = sl.primitiveValue(_bufferNumber);
		sc.b_allocMemcpyFloat32Array(
			b,
			a.numberOfFrames,
			a.numberOfChannels,
			a.sampleRate,
			a.interleavedData
		);
		>
		nil
	}

	channelData { :self :index |
		<primitive:
		const a = sl.primitiveValue(_self);
		const b = sl.primitiveValue(_index);
		const zeroIndex = Number(b) - 1.0;
		return sl.slFloat32Array(a.channelData(zeroIndex));
		>
	}

	interleavedData { :self |
		<primitive:
		const a = sl.primitiveValue(_self);
		return sl.slFloat32Array(a.interleavedData);
		>
	}

	numberOfChannels { :self |
		<primitive:
		const a = sl.primitiveValue(_self);
		return sl.slInteger(BigInt(a.numberOfChannels));
		>
	}

	numberOfFrames { :self |
		<primitive:
		const a = sl.primitiveValue(_self);
		return sl.slInteger(BigInt(a.numberOfFrames));
		>
	}

	pseudoSlotNameList { :self |
		['interleavedData', 'numberOfChannels', 'numberOfFrames', 'sampleRate', 'url']
	}

	sampleRate { :self |
		<primitive:
		const a = sl.primitiveValue(_self);
		return sl.slFloat(a.sampleRate);
		>
	}

	url { :self |
		<primitive:
		const a = sl.primitiveValue(_self);
		return a.url; /* Url */
		>
	}

}

+ArrayBuffer {

	SoundFile { :self :url |
		<primitive:
		const a = sl.primitiveValue(_self);
		const b = sl.primitiveValue(_url);
		return sc.arrayBufferToSoundFile(b, a); /* SoundFile */
		>
	}

}

+Float32Array {

	SoundFile { :interleavedData :numberOfChannels :numberOfFrames :sampleRate :urlOrNil |
		<primitive:
		const a = sl.primitiveValue(_interleavedData);
		const b = sl.primitiveValue(_numberOfChannels);
		const c = sl.primitiveValue(_numberOfFrames);
		const d = sl.primitiveValue(_sampleRate);
		const e = sl.primitiveValue(_urlOrNil);
		return new sc.SoundFile(a, Number(b), Number(c), d, e); /* SoundFile */
		>
	}

}

+@Url {

	SoundFile { :self |
		<primitive:
		const a = sl.primitiveValue(_self);
		return sc.fetchSoundFile(a); /* SoundFile */
		>
	}

}
