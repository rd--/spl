+Float {

	arcCos { :self |
		self.isBetween(-1.0, 1.0).if {
			self.uncheckedArcCos
		} {
			Complex(self, 0.0).arcCos
		}
	}

	[arcCsc, arcCosecant] { :self |
		self.isZero.if {
			Infinity
		} {
			(1.0 / self).arcSin
		}
	}

	[arcSec, arcSecant] { :self |
		self.isZero.if {
			Infinity
		} {
			(1.0 / self).arcCos
		}
	}

	arcSin { :self |
		self.isBetween(-1.0, 1.0).if {
			self.uncheckedArcSin
		} {
			Complex(self, 0.0).arcSin
		}
	}

	arcTan { :self |
		<primitive:
		const a = sl.primitiveValue(_self);
		return sl.slFloat(Math.atan(a));
		>
	}

	arcTan { :self :operand |
		operand.atan2(self)
	}

	atan2 { :self :operand |
		<primitive:
		const a = sl.primitiveValue(_self);
		const b = sl.primitiveValue(_operand);
		if(sl.isJsFloat(b)) {
			return sl.slFloat(Math.atan2(a, b));
		}
		>
		operand.adaptToNumberAndApply(self, atan2/2)
	}

	cos { :self |
		<primitive:
		const a = sl.primitiveValue(_self);
		return sl.slFloat(Math.cos(a));
		>
	}

	[cot, cotangent] { :self |
		1.0 / self.tan
	}

	[csc, cosecant] { :self |
		1.0 / self.sin
	}

	[sec, secant] { :self |
		1.0 / self.cos
	}

	sin { :self |
		<primitive:
		const a = sl.primitiveValue(_self);
		return sl.slFloat(Math.sin(a));
		>
	}

	tan { :self |
		<primitive:
		const a = sl.primitiveValue(_self);
		return sl.slFloat(Math.tan(a));
		>
	}

	uncheckedArcCos { :self |
		<primitive:
		const a = sl.primitiveValue(_self);
		return sl.slFloat(Math.acos(a));
		>
	}

	uncheckedArcSin { :self |
		<primitive:
		const a = sl.primitiveValue(_self);
		return sl.slFloat(Math.asin(a));
		>
	}

}

+Complex {

	arcCos { :self |
		(self.imaginary = 0.0).if {
			(self.real.abs > 1.0).if {
				Complex(
					(self.real < 0.0).if {
						1.0.pi
					} {
						0.0
					},
					self.real.copySign(self.real.abs.arcCosh)
				)
			} {
				Complex(
					self.real.arcCos,
					0.0
				)
			}
		} {
			let tmp = (self.absSquare - 1.0) / 2.0;
			let delta = tmp.square + self.imaginary.square;
			let sh2y = tmp + delta.sqrt;
			let shy = sh2y.sqrt;
			let ch2y = 1.0 + sh2y;
			let chy = ch2y.sqrt;
			Complex(
				(self.real / chy).arcCos,
				self.imaginary.copySign(shy.arcSinh.negate)
			)
		}
	}

	[arcCsc, arcCosecant] { :z |
		let a = (1J0 - (1J0 / z.square)).sqrt;
		let b = (a + (1I / z)).log;
		-1I * b
	}

	[arcSec, arcSecant] { :z |
		let a = (1J0 - (1J0 / z.square)).sqrt;
		let b = (a + (1I / z)).log;
		0.5.pi + (1I * b)
	}

	arcSin { :self |
		(self.imaginary = 0.0).if {
			(self.real.abs > 1.0).if {
				Complex(
					0.5.pi * self.real.sign,
					self.real.copySign(self.real.abs.arcCosh).negate
				)
			} {
				Complex(
					self.real.arcSin,
					0.0
				)
			}
		} {
			let tmp = (self.absSquare) - 1.0 / 2.0;
			let delta = tmp.square + self.imaginary.square;
			let sh2y = tmp + delta.sqrt;
			let shy = sh2y.sqrt;
			let ch2y = 1.0 + sh2y;
			let chy = ch2y.sqrt;
			Complex(
				(self.real / chy).arcSin,
				self.imaginary.copySign(shy.arcSinh)
			)
		}
	}

	arcTan { :self |
		let r2 = self.absSquare;
		Complex(
			(1.0 - r2).arcTan(self.real * 2.0) / 2.0,
			((r2 + (self.imaginary * 2.0) + 1.0) / (r2 - (self.imaginary * 2.0) + 1.0)).log / 4.0
		)
	}

	arcTan { :self :aNumber |
		self.isZero.if {
			aNumber.isZero.if {
				Complex(0.0, 0.0)
			} {
				Complex(1.0.pi / aNumber.real.copySign(2.0), 0.0)
			}
		} {
			let answer = (aNumber / self).arcTan;
			(self.real < 0.0).if {
				answer + 1.0.pi
			} {
				(answer.real > 1.0.pi).if {
					answer - 2.0.pi
				} {
					answer
				}
			}
		}
	}

	cos { :self |
		self.i.cosh
	}

	[csc, cosecant] { :self |
		1.0 / self.sin
	}

	[sec, secant] { :self |
		1.0 / self.cos
	}

	sin { :self |
		self.i.sinh.i.negate
	}

	tan { :self |
		self.sin / self.cos
	}

}

+[Float, Complex] {

	[arcCot, arcCotangent] { :self |
		(1.0 / self).arcTan
	}

	[arcHarversine, inverseHaversine] { :self |
		2.0 * self.sqrt.arcSin
	}

	haversine { :self |
		0.5 * (1.0 - self.cos)
	}

}

+@Number {

	cosDegrees { :self |
		(90.0 - (180.0 + self % 360.0 - 180.0).abs).degreesToRadians.sin
	}

	sinDegrees { :self |
		(90.0 - self).cosDegrees
	}

	sincHistorical { :self |
		self.isZero.if {
			1
		} {
			self.sin / self
		}
	}

	sincNormalized { :self |
		self.pi.sincHistorical
	}

	sobolevaModifiedTanh { :a :b :c :d |
		{ :x |
			((a * x).exp - (b.negate * x).exp) / ((c * x).exp + (d.negate * x).exp)
		}
	}

}

+@Collection {

	arcCos { :self |
		self.collect(arcCos/1)
	}

	[arcCot, arcCotangent] { :self |
		self.collect(arcCot/1)
	}

	[arcCsc, arcCosecant] { :self |
		self.collect(arcCsc/1)
	}

	[arcSec, arcSecant] { :self |
		self.collect(arcSec/1)
	}

	arcSin { :self |
		self.collect(arcSin/1)
	}

	arcTan { :self |
		self.collect(arcTan/1)
	}

	cos { :self |
		self.collect(cos/1)
	}

	cosDegrees { :self |
		self.collect(cosDegrees/1)
	}

	[cot, cotangent] { :self |
		self.collect(cot/1)
	}

	[csc, cosecant] { :self |
		self.collect(csc/1)
	}

	haversine { :self |
		self.collect(haversine/1)
	}

	inverseHaversine { :self |
		self.collect(inverseHaversine/1)
	}

	[sec, secant] { :self |
		self.collect(sec/1)
	}

	sin { :self |
		self.collect(sin/1)
	}

	sinDegrees { :self |
		self.collect(sinDegrees/1)
	}

	sincHistorical { :self |
		self.collect(sincHistorical/1)
	}

	sincNormalized { :self |
		self.collect(sincNormalized/1)
	}

}

+@Sequence {

	arcTan { :self :operand |
		operand.adaptToCollectionAndApply(self, arcTan/2)
	}

	atan2 { :self :operand |
		operand.adaptToCollectionAndApply(self, atan2/2)
	}

}

+@ImplicitFloat {

	arcCos { :self |
		Float(self).arcCos
	}

	[arcCot, arcCotangent] { :self |
		Float(self).arcCot
	}

	[arcCsc, arcCosecant] { :self |
		Float(self).arcCsc
	}

	[arcSec, arcSecant] { :self |
		Float(self).arcSec
	}

	arcSin { :self |
		Float(self).arcSin
	}

	arcTan { :self |
		Float(self).arcTan
	}

	arcTan { :self :operand |
		Float(self).arcTan(
			Float(operand)
		)
	}

	atan2 { :self :operand |
		Float(self).atan2(
			Float(operand)
		)
	}

	cos { :self |
		Float(self).cos
	}

	[cot, cotangent] { :self |
		Float(self).cot
	}

	[csc, cosecant] { :self |
		Float(self).cos
	}

	haversine { :self |
		Float(self).haversine
	}

	inverseHaversine { :self |
		Float(self).inverseHaversine
	}

	[sec, secant] { :self |
		Float(self).sec
	}

	sin { :self |
		Float(self).sin
	}

	tan { :self |
		Float(self).tan
	}

}

+[Integer, @SmallInteger] {

	cosDerivative { :self |
		(self % 4L).caseOf(
			[
				0L -> { cos/1 },
				1L -> { { :x | 0.0 - x.sin } },
				2L -> { { :x | 0.0 - x.cos } },
				3L -> { sin/1 }
			]
		)
	}

	sinDerivative { :self |
		(self % 4L).caseOf(
			[
				0L -> { sin/1 },
				1L -> { cos/1 },
				2L -> { { :x | 0.0 - x.sin } },
				3L -> { { :x | 0.0 - x.cos } }
			]
		)
	}

}
