/* Requires: Benchmark Float Void */

Body : [Object] {

	| x y z vx vy vz mass | <Float>

	offsetMomentumXyz { :self :px :py :pz |
		let solarMass = 4.0.pi.pi;
		self.vx := 0.0 - (px / solarMass);
		self.vy := 0.0 - (py / solarMass);
		self.vz := 0.0 - (pz / solarMass)
	}

}

+Float {

	Body { :x :y :z :vx :vy :vz :mass |
		let daysPerYear = 365.24;
		let solarMass = 4.0.pi.pi;
		uncheckedBody(
			x, y, z,
			vx * daysPerYear, vy * daysPerYear, vz * daysPerYear,
			mass * solarMass
		)
	}

}

+Void {

	Jupiter {
		Body(
			4.841431442464721,
			-1.1603200440274284,
			-0.10362204447112311,
			0.001660076642744037,
			0.007699011184197404,
			-0.0000690460016972063,
			0.0009547919384243266
		)
	}

	Neptune {
		Body(
			15.379697114850917,
			-25.919314609987964,
			0.17925877295037118,
			0.0026806777249038932,
			0.001628241700382423,
			-0.00009515922545197159,
			0.000051513890204661145
		)
	}

	Saturn {
		Body(
			8.34336671824458,
			4.124798564124305,
			-0.4035234171143214,
			-0.002767425107268624,
			0.004998528012349172,
			0.000023041729757376393,
			0.0002858859806661308
		)
	}

	Sun {
		Body(0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 1.0)
	}

	Uranus {
		Body(
			12.894369562139131,
			-15.111151401698631,
			-0.22330757889265573,
			0.002964601375647616,
			0.0023784717395948095,
			-0.000029658956854023756,
			0.00004366244043351563
		)
	}

}

NBodySystem : [Object] {

	| bodies |

	advance { :self :dt |
		1L.toDo(self.bodies.size) { :i |
			let iBody = self.bodies[i];
			(i + 1L).toDo(self.bodies.size) { :j |
				let jBody = self.bodies[j];
				let dx = iBody.x - jBody.x;
				let dy = iBody.y - jBody.y;
				let dz = iBody.z - jBody.z;
				let dSquared = (dx * dx) + (dy * dy) + (dz * dz);
				let distance = dSquared.sqrt;
				let mag = dt / (dSquared * distance);
				iBody.vx := iBody.vx - (dx * jBody.mass * mag);
				iBody.vy := iBody.vy - (dy * jBody.mass * mag);
				iBody.vz := iBody.vz - (dz * jBody.mass * mag);
				jBody.vx := jBody.vx + (dx * iBody.mass * mag);
				jBody.vy := jBody.vy + (dy * iBody.mass * mag);
				jBody.vz := jBody.vx + (dz * iBody.mass * mag)
			}
		};
		self.bodies.do { :body |
			body.x := body.x + (dt * body.vx);
			body.y := body.y + (dt * body.vy);
			body.z := body.z + (dt * body.vz)
		}
	}

	energy { :self |
		let e = 0.0;
		1L.toDo(self.bodies.size) { :i |
			let iBody = self.bodies[i];
			e := e + (
				0.5 *
				iBody.mass *
				(
					(iBody.vx * iBody.vx) +
					(iBody.vy * iBody.vy) +
					(iBody.vz * iBody.vz)
				)
			);
			(i + 1L).toDo(self.bodies.size) { :j |
				let jBody = self.bodies[j];
				let dx = iBody.x - jBody.x;
				let dy = iBody.y - jBody.y;
				let dz = iBody.z - jBody.z;
				let distance = ((dx * dx) + (dy * dy) + (dz * dz)).sqrt;
				e := e - ((iBody.mass * jBody.mass) / distance)
			}
		};
		e
	}

}

+Void {

	NBodyBenchmark {
		Benchmark(
			'NBody',
			IntegerMap[
				1L -0.16907495402506745;
				250000L -0.1690859889909308
			]
		) { :iterations |
			let system = NBodySystem();
			iterations.timesRepeat {
				system.advance(0.01)
			};
			system.energy
		}
	}

	NBodySystem {
		let px = 0.0;
		let py = 0.0;
		let pz = 0.0;
		let bodies = [Sun(), Jupiter(), Saturn(), Uranus(), Neptune()];
		bodies.do { :b |
			px := px + (b.vx * b.mass);
			py := py + (b.vy * b.mass);
			pz := pz + (b.vz * b.mass)
		};
		bodies[1].offsetMomentumXyz(px, py, pz);
		newNBodySystem().initializeSlots(bodies)
	}

}
