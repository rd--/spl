/* Requires: List String System */

Package! : [Object, Equal, Compare] {

	addDependenciesTo! { :self :aSequence |
		let packageNames = self.requires;
		packageNames.ifNotEmpty {
			let packages = packageNames.collect { :each |
				system.package(each)
			};
			aSequence.addAllFirst!(packages);
			packages.do { :each |
				each.addDependenciesTo!(aSequence)
			}
		}
	}

	categorisedName { :self |
		self.category ++ '-' ++ self.name
	}

	category { :self |
		<primitive:	/* (Package) -> String */
		const p1 = _self;
		return p1.category;
		>
	}

	compare { :self :aPackage |
		aPackage.requires.includes(self.name).if {
			-1
		} {
			compareOn(self, aPackage, name/1)
		}
	}

	dependencies { :self |
		let answer = [];
		self.addDependenciesTo!(answer);
		answer.copyWithoutIdenticalElements
	}

	isEqualBy { :self :anObject :aFunction/2 |
		self == anObject
	}

	isLoaded { :self |
		<primitive:	/* (Package) -> Boolean */
		const p1 = _self;
		return p1.isLoaded;
		>
	}

	load { :self |
		system.loadPackage(self)
	}

	name { :self |
		<primitive:	/* (Package) -> String */
		const p1 = _self;
		return p1.name;
		>
	}

	pseudoSlotNameList { :self |
		['category', 'isLoaded', 'name', 'requires', 'text', 'url']
	}

	require { :self |
		self.isLoaded.ifFalse {
			let requirements = self.dependencies.reject(isLoaded/1).collect(name/1);
			(requirements ++ [self.name]).loadPackageSequence
		}
	}

	requires { :self |
		<primitive:	/* (Package) -> String[] */
		const p1 = _self;
		return p1.requires;
		>
	}

	text { :self |
		<primitive:	/* (Package) -> String */
		const p1 = _self;
		return p1.text;
		>
	}

	url { :self |
		<primitive:	/* (Package) -> String */
		const p1 = _self;
		return p1.url;
		>
	}

}

+Record {

	Package { :self |
		Package(
			self.atIfAbsentPut!('Category') {
				system.categoryDictionary.categoryOf('type', self['Name'])
			},
			self['Name'],
			self.atIfAbsent('Requires') {
				[]
			},
			self.atIfAbsentPut!('Url') {
				self.derivePackageUrl
			},
			''
		)
	}

	derivePackageUrl { :self |
		[
			self['Category'],
			'/',
			self['Name'],
			'.sl'
		].stringCatenate
	}

}

+String {

	Package { :self :name :requires :url :text |
		<primitive:
		const p1 = _self;
		const p2 = _name;
		const p3 = _requires;
		const p4 = _url;
		const p5 = _text;
		return new sl.Package(p1, p2, p3, p4, p5);
		>
	}

	isQualifiedPackageName { :self |
		self.includesSubstring('-')
	}

	parsePackageHeader { :self |
		let fields = self.firstPliComment.splitOn(',');
		fields.collectCatenate { :each |
			let [key, value] = each.withBlanksTrimmed.splitOn(': ');
			key.caseOf([
				'Package' -> {
					let [category, name] = value.withBlanksTrimmed.parseQualifiedPackageName;
					['Category' -> category, 'Name' -> name]
				},
				'Requires' -> {
					[key -> value.withBlanksTrimmed.words]
				}
			]) {
				self.error('parsePackageHeader: unknown field', [key])
			}
		}.Record
	}

	parseQualifiedPackageName { :self |
		let [category, name] = self.splitOn('-');
		[category, name]
	}

}

+List {

	loadPackages { :self |
		self.do { :each |
			each.isLoaded.ifTrue {
				self.error('loadPackages: package loaded', [each.name])
			}
		};
		self.collect(name/1).loadPackageSequence
	}

}

+System {

	availablePackages { :self |
		self.indexedPackages.difference(self.loadedPackages)
	}

	includesPackage { :self :name |
		self.packageDictionary.includesIndex(name)
	}

	indexedPackages { :self |
		self.packageDictionary.values
	}

	loadPackage { :self :package |
		[
			package.categorisedName
		].loadLocalPackageSequence
	}

	loadedPackages { :self |
		self.packageDictionary.values.select(isLoaded/1)
	}

	package { :self :name |
		name.isQualifiedPackageName.if {
			let [categoryName, packageName] = name.parseQualifiedPackageName;
			let package = self.packageDictionary[packageName];
			(categoryName = package.category & {
				self.includesPackage(packageName)
			}).if {
				package
			} {
				self.error('package: category name mismatch or package not registered', [name])
			}
		} {
			self.includesPackage(name).if {
				self.packageDictionary[name]
			} {
				self.error('package: package not registered', [name])
			}
		}
	}

	registerPackage { :self :package |
		self.packageDictionary.includesIndex(package.name).if {
			self.error('registerPackage: package exists', [package.name])
		} {
			self.packageDictionary[package.name] := package
		}
	}

}
