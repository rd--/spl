+@RandomNumberGenerator {

	multivariateUniformDistribution { :self :a :b |
		let u = { self.nextRandomFloat } ! a.size;
		u * (b - a) + a
	}

	uniformDistribution { :self :a :b |
		let u = self.nextRandomFloat;
		u * (b - a) + a
	}

}

UniformDistribution : [Object, Equal, ProbabilityDistribution] {

	| a b | <Float>

	cdf { :self |
		let a = self.a;
		let b = self.b;
		{ :x |
			(x < a).if {
				0
			} {
				(x > b).if {
					1
				} {
					(x - a) / (b - a)
				}
			}
		}
	}

	dimensions { :self |
		self.a.size
	}

	entropy { :self |
		(self.b - self.a).log
	}

	excessKurtosis { :self |
		6/5
	}

	kurtosis { :self |
		9/5
	}

	mean { :self |
		(self.a + self.b) / 2
	}

	median { :self |
		(self.a + self.b) / 2
	}

	pdf { :self |
		let a = self.a;
		let b = self.b;
		{ :x |
			x.isBetween(a, b).if {
				1 / (b - a)
			} {
				0
			}
		}
	}

	quantileFunction { :self |
		let a = self.a;
		let b = self.b;
		{ :q |
			(q < 0).if {
				a
			} {
				(q > 1).if {
					b
				} {
					(a * (1 - q)) + (b * q)
				}
			}
		}
	}

	randomVariate { :self :r :shape |
		let a = self.a;
		let b = self.b;
		{
			r.uniformDistribution(a, b)
		} ! shape
	}

	skewness { :self |
		0
	}

	standardDeviation { :self |
		self.variance.sqrt
	}

	variance { :self |
		(self.b - self.a).square / 12
	}

}

MultivariateUniformDistribution : [Object, Equal, ProbabilityDistribution] {

	| a b | <List>

	randomVariate { :self :r :shape |
		let a = self.a;
		let b = self.b;
		{
			r.multivariateUniformDistribution(a, b)
		} ! shape
	}

}

+Float {

	UniformDistribution { :a :b |
		uncheckedUniformDistribution(a, b)
	}

}

+List {

	MultivariateUniformDistribution { :a :b |
		uncheckedMultivariateUniformDistribution(a, b)
	}

}
