+@Number {

	aizawaEquation { :a :b :c :d :e :f |
		{ :t :v |
			let [x, y, z] = v;
			[
				((z - b) * x) - (d * y),
				(d * x) + ((z - b) * y),
				c + (a * z) - (z.cube / 3.0) - ((x.square + y.square) * (1.0 + (e * z))) + (f * z * x.cube)
			]
		}
	}

	arneodoEquation { :a :b :c |
		{ :t :v |
			let [x, y, z] = v;
			[
				y,
				z,
				0.0 - (a * x) - (b * y) - z + (c * x.cube)
			]
		}
	}

	coulletEquation { :a :b :c :d |
		{ :t :v |
			let [x, y, z] = v;
			[
				y,
				z,
				(a * x) + (b * y) + (c * z) + (d * x.cube)
			]
		}
	}

	dequanLiEquation { :a :c :d :e :k :f |
		{ :t :v |
			let [x, y, z] = v;
			[
				(a * (y - x)) + (d * x * z),
				(k * x) + (f * y) - (x * z),
				(c * z) + (x * y) - (e * x * x)
			]
		}
	}

	doublePendulumEquation { :g :l :m |
		/* https://github.com/myphysicslab/myphysicslab/blob/master/src/sims/pendulum/DoublePendulumSim.ts */
		let [l1, l2] = l;
		let [m1, m2] = m;
		{ :t :v |
			let [theta1, omega1, theta2, omega2] = v;
			let a = g * ((2.0 * m1) + m2) * sin(theta1);
			let b = g * m2 * sin(theta1 - (2.0 * theta2));
			let c = 2.0 * m2 * (omega2 ^ 2.0) * l2 * sin(theta1 - theta2);
			let d = m2 * (omega1 ^ 2) * l1 * sin(2.0 * (theta1 - theta2));
			let e = (2.0 * m1) + m2 - (m2 * cos(2.0 * (theta1 - theta2)));
			let f = (m1 + m2) * (omega1 ^ 2.0) * l1;
			let h = g * (m1 + m2) * cos(theta1);
			let i = m2 * (omega2 ^ 2.0) * l2 * cos(theta1 - theta2);
			let j = 2.0 * sin(theta1 - theta2);
			[
				omega1,
				(0.0 - a - b - c - d) / (l1 * e),
				omega2,
				((f + h + i) * j) / (l2 * e)
			]
		}
	}

	duffingEquation { :gamma :delta :omega |
		{ :t :v |
			let [x, y] = v;
			[
				y,
				x - (x ^ 3.0) - (delta * y) + (gamma * (omega * t).cos)
			]
		}
	}

	henonHeilesEquation { :lambda |
		{ :t :v |
			let [x, y, px, py] = v;
			[
				px,
				py,
				0.0 - x - (lambda * 2.0 * x * y),
				0.0 - y - (lambda * ((x * x) - (y * y)))
			]
		}
	}

	lorenzEquation { :rho :sigma :beta |
		{ :t :v |
			let [x, y, z] = v;
			[
				sigma * (y - x),
				x * (rho - z) - y,
				(x * y) - (beta * z)
			]
		}
	}

	lotkaVolterraEquations { :alpha :beta :gamma :delta |
		{ :t :v |
			let [x, y] = v;
			[
				(alpha * x) - (beta * x * y),
				0.0 - (gamma * y) + (delta * x * y)
			]
		}
	}

	noseHooverEquation { :alpha |
		{ :t :v |
			let [x, y, z] = v;
			[
				0.0 - y + (x * z),
				x,
				alpha * ((x * x) - 1.0)
			]
		}
	}

	pendulumEquation { :g :l :m :b :a :k |
		/* https://github.com/myphysicslab/myphysicslab/blob/master/src/sims/pendulum/PendulumSim.ts */
		{ :t :v |
			let [theta1, theta2] = v;
			let mll = m * l * l;
			let z1 = (g / l).negate * sin(theta1);
			let z2 = z1 - ((b / mll) * theta2);
			let z3 = z2 + ((a / mll) * cos(k * t));
			[
				theta2,
				z3
			]
		}
	}

	rosslerEquation { :a :b :c |
		{ :t :v |
			let [x, y, z] = v;
			[
				0.0 - y - z,
				x + (a * y),
				b + (z * (x - c))
			]
		}
	}

	rucklidgeEquation { :k :a |
		{ :t :v |
			let [x, y, z] = v;
			[
				0.0 - (k * x) + (a * y) - (y * z),
				x,
				0.0 - z + (y * y)
			]
		}
	}

	vanDerPolEquation { :mu |
		{ :t :v |
			let [x, y] = v;
			[
				y,
				(mu * (1.0 - (x ^ 2.0)) * y) - x
			]
		}
	}

}

+Function {

	eulerMethod { :self/2 :y0 :x0 :x1 :h |
		let x = x0;
		let y = y0;
		let vx = [x0];
		let vy = [y0];
		{
			x < x1
		}.whileTrue {
			x := x + h;
			y := y + (h * self(x, y));
			vx.add!(x);
			vy.add!(y)
		};
		[vx, vy]
	}

	midpointMethod { :f/2 :y0 :x0 :x1 :h |
		let x = x0;
		let y = y0;
		let vx = [x0];
		let vy = [y0];
		let hh = h / 2.0;
		{
			x < x1
		}.whileTrue {
			let a = f(x, y);
			let b = f(x + hh, y + (hh * a));
			x := x + h;
			y := y + (h * b);
			vx.add!(x);
			vy.add!(y)
		};
		[vx, vy]
	}

	rungeKuttaMethod { :self/2 :y0 :x0 :x1 :h |
		let f/2 = self/2;
		let x = x0;
		let y = y0;
		let vx = [x0];
		let vy = [y0];
		{
			x < x1
		}.whileTrue {
			let k1 = h * f(x, y);
			let k2 = h * f(x + (0.5 * h), y + (0.5 * k1));
			let k3 = h * f(x + (0.5 * h), y + (0.5 * k2));
			let k4 = h * f(x + h, y + k3);
			x := x + h;
			y := y + ((k1 + k2 + k2 + k3 + k3 + k4) / 6);
			vx.add!(x);
			vy.add!(y)
		};
		[vx, vy]
	}

}
