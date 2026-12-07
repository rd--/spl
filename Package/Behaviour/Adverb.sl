/* Requires: Function */

+Function {

	atop { :self/2 :aFunction/1 |
		{ :anObject :anotherObject |
			aFunction(self(anObject, anotherObject))
		}
	}

	[bindLeft, bind] { :self/2 :anObject |
		{ :each |
			self(anObject, each)
		}
	}

	bindRight { :self/2 :anObject |
		{ :each |
			self(each, anObject)
		}
	}

	e { :self/2 |
		{ :alpha :beta |
			alpha.withCollectEqual(beta, self/2)
		}
	}

	each { :self |
		(self.argumentCount = 1).if {
			{ :aCollection |
				aCollection.collect(self)
			}
		} {
			{ :alpha :beta |
				alpha.withCollect(beta.nest, self)
			}
		}
	}

	f { :self/2 |
		{ :alpha :beta |
			alpha.withCollectFolding(beta, self/2)
		}
	}

	inner { :self/2 :aFunction/2 |
		{ :p :q |
			self/2.inner(p, q, aFunction/2)
		}
	}

	map { :self/2 |
		{ :alpha :beta |
			alpha.withCollect(beta, self/2)
		}
	}

	outer { :self/2 |
		{ :u :v |
			u.isMatrix.if {
				let [m, n] = u.shape;
				{ :i :j |
					u[i][j] * v
				}.table(1L.to(m), 1L.to(n))
			} {
				u.collect { :alpha |
					v.collect { :beta |
						self(alpha, beta)
					}
				}
			}
		}
	}

	over { :f/2 :g/1 |
		{ :p :q |
			f(p.g, q.g)
		}
	}

	power { :self/1 :count |
		{ :each |
			count.timesRepeat {
				each := self(each)
			};
			each
		}
	}

	s { :self/2 |
		{ :alpha :beta |
			alpha.withCollectTruncating(beta, self/2)
		}
	}

	self { :self/2 |
		{ :each |
			self(each, each)
		}
	}

	swap { :self/2 |
		(self/2.argumentCount != 2).ifTrue {
			self/2.error('swap: not two argument function')
		};
		{ :alpha :beta |
			self(beta, alpha)
		}
	}

	t { :self/2 |
		{ :alpha :beta |
			alpha.withCollectTable(beta, self/2)
		}
	}

	w { :self/2 |
		{ :alpha :beta |
			alpha.withCollectWrapping(beta, self/2)
		}
	}

	x { :self/2 |
		{ :alpha :beta |
			alpha.withCollectCrossed(beta, self/2)
		}
	}

}
