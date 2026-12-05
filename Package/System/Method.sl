MethodInformation! : [Object] {

	arity { :self |
		<primitive:
		return _self.arity;
		>
	}

	name { :self |
		<primitive:
		return _self.name;
		>
	}

	origin { :self |
		<primitive:
		return _self.origin;
		>
	}

	packageName { :self |
		<primitive:
		return _self.packageName;
		>
	}

	parameterNames { :self |
		<primitive:
		return _self.parameterNames;
		>
	}

	pseudoSlotNameList { :self |
		['name', 'packageName', 'parameterNames', 'sourceCode', 'origin']
	}

	sourceCode { :self |
		<primitive:
		return _self.sourceCode;
		>
	}

}

Method! : [Object, Equal] {

	arity { :self |
		self.information.arity
	}

	compiledFunction { :self |
		<primitive:
		return _self.compiledFunction;
		>
	}

	definition { :self |
		'	' ++ self.name ++ ' ' ++ self.sourceCode
	}

	definitionMutate! { :self :aString |
		system.evaluate(
			[
				'+',
				self.origin.name,
				'{ ',
				aString,
				' }'
			].stringCatenate
		)
	}

	information { :self |
		<primitive:
		return _self.information;
		>
	}

	[isEqual, =] { :self :anObject |
		isIdentical(self, anObject)
	}

	name { :self |
		self.information.name
	}

	operatorTokenOrQualifiedName { :self |
		(self.arity = 2).if {
			self.name.splOperatorNameToken.ifNil {
				self.qualifiedName
			}
		} {
			self.qualifiedName
		}
	}

	origin { :self |
		self.information.origin
	}

	packageName { :self |
		self.information.packageName
	}

	provenance { :self |
		'%:%'.format(
			[
				self.packageName,
				self.origin.name
			]
		)
	}

	pseudoSlotNameList { :self |
		['compiledFunction', 'information']
	}

	qualifiedName { :self |
		[
			self.name,
			'/',
			self.arity
		].stringJoin
	}

	signature { :self |
		[
			self.origin.name,
			'>>',
			self.qualifiedName
		].stringCatenate
	}

	sourceCode { :self |
		self.information.sourceCode
	}

}

+String {

	asMethodName { :self |
		self.isSplOperatorToken.if {
			self.splOperatorTokenName
		} {
			self
		}
	}

	parseMethodSignature { :self |
		let parts = self.splitOn('>>');
		(parts.size = 2L).if {
			parts
		} {
			self.error('parseMethodSignature')
		}
	}

	parseQualifiedMethodName { :self |
		let parts = self.splitOn('/');
		(parts.size = 2L).if {
			[parts[1L], parts[2L].parseDecimalInteger]
		} {
			self.error('parseQualifiedMethodName')
		}
	}

}
