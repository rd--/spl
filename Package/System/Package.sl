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
		<primitive:
		return _self.category;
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
		<primitive:
		return _self.isLoaded;
		>
	}

	load { :self |
		system.loadPackage(self)
	}

	name { :self |
		<primitive:
		return _self.name;
		>
	}

	pseudoSlotNameList { :self |
		['category', 'isLoaded', 'name', 'requires', 'text', 'url']
	}

	require { :self |
		self.isLoaded.ifFalse {
			let requirements = self.dependencies.reject(isLoaded/1).collect(name/1);
			(requirements ++ [self.name]).primitiveLoadPackageSequence
		}
	}

	requires { :self |
		<primitive:
		return _self.requires;
		>
	}

	text { :self |
		<primitive:
		return _self.text;
		>
	}

	url { :self |
		<primitive:
		return _self.url;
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
		return new sl.Package(_self, _name, _requires, _url, _text);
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
		self.collect(name/1).primitiveLoadPackageSequence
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

/*
+String {

	declareTrait { :traitName :packageName |
		<primitive:
		return sl.declareTrait(
			traitName,
			packageName
		);
		>
	}

	declareType { :typeName :isHostType :packageName :traitNameList :slotNameList :uncheckedConstructorTypeOrTraitName |
		<primitive:
		return sl.declareType(
			typeName,
			isHostType,
			packageName,
			traitNameList,
			slotNameList,
			uncheckedConstructorTypeOrTraitName
		);
		>
	}

}

+List {

	declareMethodList { :typeOrTraitNameList :packageName :methodDefinitionList |
		<primitive:
		return sl.declareMethodList(
			typeOrTraitNameList,
			packageName,
			methodDefinitionList
		)
		>
	}

}
*/
