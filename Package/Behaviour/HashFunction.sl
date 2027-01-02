+Float {

	murmurRotateLeft { :n :r |
		let a = n.bitShiftLeft(r);
		let b = n.bitShiftRightUnsigned(32.0 - r);
		a.bitOr(b)
	}

	murmurMix { :h :k |
		let c1 = 3432918353.0; /* 0xcc9e2d51 */
		let c2 = 461845907.0; /* 0x1b873593 */
		let r1 = 15.0; /* 32 - 15 === 17 */
		let r2 = 13.0; /* 32 - 13 === 19 */
		k := i32Times(k, c1);
		k := murmurRotateLeft(k, r1);
		k := i32Times(k, c2);
		let m = 5.0;
		let n = 3864292196.0; /* 0xe6546b64 */
		h := h.bitXor(k);
		h := murmurRotateLeft(h, r2);
		h := i32Times(h, m) + n;
		h.bitOr(0.0)
	}

	murmurFmix { :h |
		h := h.bitXor(16.0);
		h := i32Times(h, 2246822507.0); /* 0x85ebca6b */
		h := h.bitXor(13.0);
		h := i32Times(h, 3266489909.0); /* 0xc2b2ae35 */
		h := h.bitXor(16.0);
		h.bitShiftRightUnsigned(0.0)
	}

}

+ByteArray {

	digest { :self :algorithm String |
		self.uncheckedDigest(algorithm).then(ByteArray/1)
	}

	hash { :self :seed Integer :algorithm |
		algorithm.caseOf(
			[
				'Murmur' -> {
					self.murmurHash(seed)
				}
			]
		)
	}

	uncheckedMurmurHash { :self :seed |
		<primitive:
		const data = _self;
		const seed = Number(_seed);
		const len = data.length;
		const nblocks = len >> 2;
		let h1 = seed >>> 0;
		const c1 = 0xcc9e2d51;
		const c2 = 0x1b873593;
		for (let i = 0; i < nblocks; i++) {
			const i4 = i * 4;
			let k1 = (
				(data[i4] & 0xff) |
				((data[i4 + 1] & 0xff) << 8) |
				((data[i4 + 2] & 0xff) << 16) |
				((data[i4 + 3] & 0xff) << 24)
			);
			k1 = Math.imul(k1, c1);
			k1 = (k1 << 15) | (k1 >>> 17);
			k1 = Math.imul(k1, c2);
			h1 ^= k1;
			h1 = (h1 << 13) | (h1 >>> 19);
			h1 = (Math.imul(h1, 5) + 0xe6546b64) >>> 0;
		}
		const tailIndex = nblocks * 4;
		let k1 = 0;
		switch (len & 3) {
			case 3: {
				k1 ^= (data[tailIndex + 2] & 0xff) << 16;
			}
			/* falls through */
			case 2: {
				k1 ^= (data[tailIndex + 1] & 0xff) << 8;
			}
			/* falls through */
			case 1: {
				k1 ^= data[tailIndex] & 0xff;
				k1 = Math.imul(k1, c1);
				k1 = (k1 << 15) | (k1 >>> 17);
				k1 = Math.imul(k1, c2);
				h1 ^= k1;
			}
		}
		h1 ^= len;
		h1 ^= h1 >>> 16;
		h1 = Math.imul(h1, 0x85ebca6b);
		h1 ^= h1 >>> 13;
		h1 = Math.imul(h1, 0xc2b2ae35);
		h1 ^= h1 >>> 16;
		return h1 >>> 0;
		>
	}

	murmurHash { :self :seed |
		Integer(self.uncheckedMurmurHash(Float(seed)))
	}

	uncheckedDigest { :self :algorithm |
		<primitive:	/* (ByteArray, String) -> Promise  */
		const p1 = _self;
		const p2 = _algorithm;
		return crypto.subtle.digest(p2, p1);
		>
	}

}

+String {

	digest { :self :algorithm String |
		self.utf8ByteArray.digest(algorithm).then(base16Encode/1)
	}

	hash { :self :seed Integer :algorithm String |
		self.utf8ByteArray.hash(seed, algorithm)
	}

	murmurHash { :self :seed Integer |
		self.utf8ByteArray.murmurHash(seed)
	}

}
