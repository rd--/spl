/* Requires: Cache Fraction ScalaTuning Tuning */

RatioTuning : [Object, Store, Equal, Cache, Tuning] {

	| name description ratios octave cache | <String>

	cents { :self |
		self.ratios.collect { :each |
			each.log2 * 1200
		}
	}

	integers { :self |
		self.ratios / self.ratios.reduce(gcd/2)
	}

	intervalMatrix { :self |
		let n = self.ratios;
		n.withIndexCollect { :p :i |
			n.rotateLeft(i - 1).collect { :q |
				(q / p).octaveReduce(self.octave)
			}
		}
	}

	isConstantStructure { :self |
		let m = self.intervalMatrix;
		let t = m.transpose;
		let i = m.flatten.nub.reject(isOne/1);
		i.collect { :each |
			t.collect { :c |
				c.includes(each)
			}.boole.sum
		}.allSatisfy { :k |
			k = 1
		}
	}

	isEqualBy { :self :anObject :aFunction/2 |
		anObject.isRatioTuning & {
			self.isEqualByAtNamedSlots(
				anObject,
				['name' 'description' 'ratios' 'octave'],
				aFunction/2
			)
		}
	}

	isPythagorean { :self |
		self.primeLimit = 3
	}

	isRational { :self |
		self.ratios.allSatisfy(isRational/1)
	}

	modeList { :self |
		let r = self.ratios;
		let o = self.octave;
		let k = r.size;
		1:k.collect { :i |
			let d = r[i];
			1:k.collect { :j |
				r.atWrap(i + j - 1) / d
			}.octaveReduce(o)
		}
	}

	primeLimit { :self |
		self.cached('primeLimit') {
			self.ratios.primeLimit.max
		}
	}

	primeLimit { :self :anInteger |
		anInteger.isInteger.if {
			self.cache['primeLimit'] := anInteger
		} {
			self.error('primeLimit: invalid limit', anInteger)
		};
		self
	}

	ratiosWithOctave { :self |
		self.ratios ++ [self.octave]
	}

	size { :self |
		self.ratios.size
	}

	storeString { :self |
		self.storeStringAsInitializeSlotsOmitting(['cache'])
	}

}

+String {

	RatioTuning { :self :description :ratiosOrIntegers :octave |
		let ratios = ratiosOrIntegers;
		ratios.anySatisfy(isFraction/1).ifFalse {
			let d = ratios.first;
			ratios := ratios.collect { :n |
				n / d
			}
		};
		uncheckedRatioTuning(self, description, ratios, octave, Record())
	}

	RatioTuning { :name :description :ratiosOrIntegers :octave :primeLimit |
		RatioTuning(name, description, ratiosOrIntegers, octave).primeLimit(primeLimit)
	}

}

+List {

	RatioTuning { :self |
		RatioTuning(
			'*Unnamed tuning*',
			'*Undescribed tuning*',
			self,
			2/1
		)
	}

}

+ScalaTuning {

	RatioTuning { :self |
		RatioTuning(
			self.name,
			self.description,
			self.ratios,
			self.octave,
			self.primeLimit
		)
	}

}
