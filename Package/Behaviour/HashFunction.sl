+ByteArray {

	digest { :self :algorithm String |
		self.uncheckedDigest(algorithm).then(ByteArray/1)
	}

	hash { :self :seed Integer |
		let f/0 = self.murmurHashGenerator(seed);
		f()
	}

	hash { :self |
		self.hash(2166136261L)
	}

	murmurHashGenerator { :self :seed |
		<primitive:
		const p1 = _self;
		const p2 = _seed;
		let h = Number(p2) >>> 0;
		function rotateLeft(n, r) {
			return (n << r) | (n >>> (32 - r));
		}
		function mix (h, k) {
			const c1 = 0xcc9e2d51; /* 0xcc9e2d51 === 3432918353 */
			const c2 = 0x1b873593; /* 0x1b873593 ===  461845907 */
			const r1 = 15; /* 32 - 15 === 17 */
			const r2 = 13; /* 32 - 13 === 19 */
			k = Math.imul(k, c1);
			k = rotateLeft(k, r1);
			k = Math.imul(k, c2);
			const m = 5;
			const n = 0xe6546b64; /* 0xe6546b64 === 3864292196 */
			h ^= k;
			h = rotateLeft(h, r2);
			h = Math.imul(h, m) + n;
			return h;
		}
		function fmix (h) {
			h ^= h >>> 16;
			h = Math.imul(h, 0x85ebca6b); /* 0x85ebca6b === 2246822507 */
			h ^= h >>> 13;
			h = Math.imul(h, 0xc2b2ae35); /* 0xc2b2ae35 === 3266489909 */
			h ^= h >>> 16;
			return h;
		};
		const key = p1;
		const len = key.length;
		for (let i = 0; i < len; i++) {
			h = mix(h, key[i]) | 0;
		}
		h ^= len & 0xffffffff; /* 0xffffffff === 4294967295 */
		return function () {
			h = fmix(h) >>> 0;
			return h;
		};
		>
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

	hash { :self :seed Integer |
		let f/0 = self.murmurHashGenerator(seed);
		f()
	}

	hash { :self |
		self.hash(2166136261L)
	}

	murmurHashGenerator { :self :seed Integer |
		self.utf8ByteArray.murmurHashGenerator(seed)
	}

}
