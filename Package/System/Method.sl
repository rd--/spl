MethodInformation! : [Object] {

	arity { :self |
		<primitive:	/* (MethodInformation) -> Integer */
		const p1 = _self;
		return p1.arity;
		>
	}

	name { :self |
		<primitive:	/* (MethodInformation) -> String */
		const p1 = _self;
		return p1.name;
		>
	}

	origin { :self |
		<primitive:	/* (MethodInformation) -> Trait|Type */
		const p1 = _self;
		return p1.origin;
		>
	}

	packageName { :self |
		<primitive:	/* (MethodInformation) -> String */
		const p1 = _self;
		return p1.packageName;
		>
	}

	parameterNames { :self |
		<primitive:	/* (MethodInformation) -> String[] */
		const p1 = _self;
		return p1.parameterNameList;
		>
	}

	pseudoSlotNameList { :self |
		['name', 'packageName', 'parameterNames', 'sourceCode', 'origin']
	}

	sourceCode { :self |
		<primitive:	/* (MethodInformation) -> String */
		const p1 = _self;
		return p1.sourceCode;
		>
	}

}

Method! : [Object, Equal] {

	arity { :self |
		self.information.arity
	}

	compiledFunction { :self |
		<primitive:	/* (MethodInformation) -> Function */
		const p1 = _self;
		return p1.compiledFunction;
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
		<primitive:	/* (Method) -> MethodInformation */
		const p1 = _self;
		return p1.information;
		>
	}

	[isEqual, =] { :self :anObject |
		isIdentical(self, anObject)
	}

	name { :self |
		self.information.name
	}

	operatorTokenOrQualifiedName { :self |
		(self.arity = 2L).if {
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
			[
				parts[1L],
				parts[2L].parseDecimalInteger
			]
		} {
			self.error('parseQualifiedMethodName')
		}
	}

	resolveMethodName { :self |
		self.isSplOperatorToken.if {
			self.splOperatorTokenName
		} {
			self
		}
	}

}
