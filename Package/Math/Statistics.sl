/* Requires: LibraryItem */

+@Collection {

	arithmeticMean { :self |
		self.sum / self.size
	}

	centralFeature { :self :aFunction/2 |
		let n = self.size;
		let m = Infinity;
		let k = 0;
		1.toDo(n) { :i |
			let d = 1.to(n).collect { :j |
				aFunction(self[i], self[j])
			}.sum;
			(d < m).ifTrue {
				m := d;
				k := i
			}
		};
		self[k]
	}

	centralMoment { :self :r |
		let mean = self.mean;
		(1 / self.size) * ((self - mean) ^ r).sum
	}

	contraharmonicMean { :self |
		self.square.sum / self.sum
	}

	geometricMean { :self |
		self.product ^ (1L / self.size)
	}

	harmonicMean { :self |
		self.size / self.reciprocal.sum
	}

	[integerMean, integerAverage] { :self |
		Fraction(self.sum, self.size)
	}

	interquartileRange { :self :o |
		let [q1, q2, q3] = self.quartiles(o);
		q3 - q1
	}

	interquartileRange { :self |
		let [q1, q2, q3] = self.quartiles;
		q3 - q1
	}

	kurtosis { :self |
		self.isVector.if {
			self.centralMoment(4) / (self.centralMoment(2) ^ 2)
		} {
			self.isMatrix.if {
				self.transpose.collect(kurtosis/1)
			} {
				'kurtosis: not vector or matrix'.error
			}
		}
	}

	[mean, average] { :self |
		self.sum / self.size
	}

	meanDeviation { :self :aFunction/1 |
		(self - aFunction(self)).abs.mean
	}

	meanDeviation { :self |
		self.meanDeviation(mean/1)
	}

	meanShift { :x :d |
		x.collect { :a |
			x.select { :b |
				a.euclideanDistance(b) <= d
			}.mean
		}
	}

	meanShift { :x :d :m |
		let y = x.meanShift(d);
		(m <= 1 | { y = x }).if {
			y
		} {
			y.meanShift(d, m - 1)
		}
	}

	meanSquare { :self |
		self.square.mean
	}

	medianDeviation { :self |
		self.isVector.if {
			(self - median(self)).abs.median
		} {
			self.isMatrix.if {
				self.transpose.collect(medianDeviation/1)
			} {
				self.error('medianDeviation')
			}
		}
	}

	moment { :self :r |
		(1L / self.size) * (self ^ r).sum
	}

	percentile { :self :p :o |
		self.quantile(p / 100L, o)
	}

	percentile { :self :p |
		self.percentile(p, [0L 1L; 0L 1L])
	}

	quantile { :self :p :o |
		self.isVector.if {
			SortedList(self, isLess/2).quantile(p, o)
		} {
			self.isMatrix.if {
				self.transpose.collect { :each |
					SortedList(each, isLess/2).quantile(p, o)
				}
			} {
				'Collection>>quantile: not vector or matrix'
			}
		}
	}

	quantile { :self :p |
		self.quantile(p, [0L 0L; 1L 0L])
	}

	quartiles { :self :o |
		self.quantile([1L 2L 3L] / 4L, o)
	}

	quartiles { :self |
		self.quartiles([1/2 0L; 0L 1L])
	}

	rootMeanSquare { :self |
		self.square.mean.sqrt
	}

	sampleStandardDeviation { :self |
		(self - self.mean).square.mean.sqrt
	}

	sampleVariance { :self |
		((self - self.mean) ^ 2).sum / self.size
	}

	skewness { :self |
		self.isVector.if {
			self.centralMoment(3) / (self.centralMoment(2) ^ (3 / 2))
		} {
			self.isMatrix.if {
				self.transpose.collect(skewness/1)
			} {
				'skewness: not vector or matrix'.error
			}
		}
	}

	standardDeviation { :self |
		self.variance.sqrt
	}

	standardizedMoment { :self :r |
		self.centralMoment(r) / (self.sampleStandardDeviation ^ r)
	}

	stochasticVector { :self :k |
		let v = List(k, 0);
		self.do { :i |
			v[i] := v[i] + 1
		};
		v / v.sum
	}

	trimmedMean { :self :f |
		let [f1, f2] = f;
		let n = self.size;
		ListView(
			self.sort(isLess/2),
			1 + (f1 * n).floor,
			n - (f2 * n).floor,
			1
		).mean
	}

	variance { :self |
		((self - self.mean) ^ 2).sum / (self.size - 1)
	}

	winsorizedMean { :self :f |
		let [f1, f2] = f;
		let n = self.size;
		let z1 = self.rankedMin(1 + (f1 * n).floor);
		let z2 = self.rankedMax(1 + (f2 * n).floor);
		self.clip(z1, z2).mean
	}

}

+@Sequence {

	absoluteCorrelation { :u :v |
		let n = u.size;
		(v.size = n).if {
			u.dot(v.conjugate) / n
		} {
			u.error('absoluteCorrelation: size mismatch')
		}
	}

	absoluteCorrelationFunction { :x :hList |
		let n = x.size;
		hList.collect { :h |
			1.to(n - h).collect { :i |
				x[i] * x[i + h]
			}.sum / n
		}
	}

	blomqvistBeta { :v :w |
		(v - v.median).sign.correlation(
			(w - w.median).sign
		)
	}

	correlation { :v :w |
		v.isMatrix.if {
			v.matrixCorrelation(w)
		} {
			v.covariance(w) / (v.standardDeviation * w.standardDeviation)
		}
	}

	correlationDistance { :u :v |
		let uu = (u - u.mean);
		let vv = (v - v.mean);
		1 - ((u - u.mean).dot(v - v.mean) / (uu.norm * vv.norm))
	}

	correlationFunction { :x :hList |
		let n = x.size;
		let mu = x.mean;
		hList.collect { :h |
			let a = 1.to(n - h).collect { :i |
				(x[i] - mu) * (x[i + h] - mu)
			}.sum;
			let b = 1.to(n).collect { :i |
				(x[i] - mu).square
			}.sum;
			a / b
		}
	}

	covariance { :v :w |
		v.isMatrix.if {
			v.crossCovarianceMatrix(w)
		} {
			let n = v.size;
			let m = w.size;
			(n = m).if {
				(1 / (n - 1)) * (v - v.mean).dot((w - w.mean).conjugate)
			} {
				[v, w].error('@Sequence>>covariance: vectors must be equal')
			}
		}
	}

	covarianceFunction { :x :hList |
		let n = x.size;
		let mu = x.mean;
		hList.collect { :h |
			(1 / n) * 1.to(n - h).collect { :i |
				(x[i + h] - mu) * (x[i] - mu)
			}.sum
		}
	}

	cumulativeAverages { :self |
		let z = 0;
		let k = 0;
		self.collect { :x |
			z := z + x;
			k := k + 1;
			z / k
		}
	}

	median { :self |
		self.SortedList(precedes/2).median
	}

	spearmanRho { :u :v |
		correlation(
			u.rankingFractional,
			v.rankingFractional
		)
	}

	standardDeviation { :self |
		self.isMatrix.if {
			self.transpose.collect { :each |
				each.variance.sqrt
			}
		} {
			self.variance.sqrt
		}
	}

	standardize { :self :meanFunction/1 :deviationFunction/1 |
		let deviation = deviationFunction(self);
		(deviation = 0).if {
			self.error('@Sequence>>standardize: deviation = 0?')
		} {
			(self - meanFunction(self)) / deviation
		}
	}

	standardize { :self :meanFunction/1 |
		self.standardize(meanFunction/1, standardDeviation/1)
	}

	standardize { :self |
		self.standardize(mean/1, standardDeviation/1)
	}

	variance { :self |
		self.isMatrix.if {
			self.transpose.collect(variance/1)
		} {
			((self - self.mean) ^ 2).sum / (self.size - 1)
		}
	}

}

+List {

	gaussianFilter { :x :r |
		let sigma = r / 2;
		let k = r.negate.to(r).collect(sigma.gaussianKernel);
		let y = k.convolve(x);
		y.removeFirst!(r);
		y.removeLast!(r);
		y
	}

	geometricMeanFilter { :x :r |
		{ :y :i |
			y.geometricMean
		}.neighbourhoodMap(x, r)
	}

	harmonicMeanFilter { :x :r |
		{ :y :i |
			y.harmonicMean
		}.neighbourhoodMap(x, r)
	}

	meanFilter { :x :r |
		{ :y :i |
			y.mean
		}.neighbourhoodMap(x, r)
	}

	meanShiftFilter { :self :r :d |
		{ :each :i |
			let a = self[i];
			each.select { :b |
				a.euclideanDistance(b) <= d
			}.mean
		}.neighbourhoodMap(self, r)
	}

	medianFilter { :x :r |
		{ :y :i |
			y.median
		}.neighbourhoodMap(x, r)
	}

	nadarayaWatsonEstimator { :i :x :y :h :k/1 |
		let kx = x.collect { :each |
			((i - each) / h).collect(k/1) / h
		}.transpose;
		let w = kx / kx.collect(sum/1);
		w.dot(y)
	}

}

+@Number {

	harmonicMean { :x :y |
		2 / ((1 / x) + (1 / y))
	}

	logarithmicMean { :x :y |
		(x = y).if {
			x
		} {
			(x - y) / (x.log - y.log)
		}
	}

	stolarskyMean { :p :x :y |
		(x = y).if {
			x
		} {
			let a = (x ^ p) - (y ^ p);
			let b = p * (x - y);
			let c = 1.0 / (p - 1);
			(a / b) ^ c
		}
	}

}

+System {

	nistData { :self |
		self
		.requireLibraryItem(
			'NistEngineeringStatisticsHandbookData'
		)
	}

	nistData { :self :name :columns |
		let d = self.nistData.at(name);
		(d.isVector & { columns = [1] }).if {
			d
		} {
			d.isMatrix.if {
				let h = d[1];
				let m = d.allButFirst;
				(columns.size = 1).if {
					m.column(columns[1])
				} {
					m.columns(columns)
				}
			} {
				self.error('nistData: invalid data')
			}
		}
	}

}

LibraryItem(
	name: 'NistEngineeringStatisticsHandbookData',
	category: 'Math/Statistics',
	url: 'https://rohandrape.net/sw/hsc3-data/data/statistics/nist.json',
	mimeType: 'application/json',
	parser: identity/1
)
