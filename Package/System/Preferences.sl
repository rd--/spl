/* Requires: System */

+System {

	preference { :self :path :defaultValue |
		path.isEmpty.if {
			self.error('System>>preference: empty path')
		} {
			self.preferences.atPathOrNil(path).ifNil {
				defaultValue
			}
		}
	}

	preference! { :self :path :value |
		let r = self.preferences;
		let k = path.size;
		(k = 0L).if {
			self.error('System>>preference!: empty path')
		} {
			1L.toDo(k - 1L) { :i |
				r := r.atIfAbsentPut!(path[i]) {
					Record()
				}
			};
			r.put!(path[k], value)
		}
	}

	preferences { :self |
		self.cached('preferences') {
			Record()
		}
	}

}
