MethodInformation! : [Object] {

	arity { :self |
		<primitive:
		const a = sl.primitiveValue(_self);
		return sl.slInteger(a.arity);
		>
	}

	name { :self |
		<primitive:
		const a = sl.primitiveValue(_self);
		return sl.slString(a.name);
		>
	}

	origin { :self |
		<primitive:
		const a = sl.primitiveValue(_self);
		return a.origin; /* Trait | Type */
		>
	}

	packageName { :self |
		<primitive:
		const a = sl.primitiveValue(_self);
		return sl.slString(a.packageName);
		>
	}

	parameterNames { :self |
		<primitive:
		const a = sl.primitiveValue(_self);
		return sl.slStringList(a.parameterNames);
		>
	}

	pseudoSlotNameList { :self |
		['name', 'packageName', 'parameterNames', 'sourceCode', 'origin']
	}

	sourceCode { :self |
		<primitive:
		const a = sl.primitiveValue(_self);
		return sl.slString(a.sourceCode);
		>
	}

}

Method! : [Object, Equal] {

	arity { :self |
		self.information.arity
	}

	compiledFunction { :self |
		<primitive:
		const a = sl.primitiveValue(_self);
		return sl.slFunction(a.compiledFunction);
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
		const a = sl.primitiveValue(_self);
		return a.information; /* MethodInformation */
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

	resolveMethodName { :self |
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
			[
				parts[1L],
				parts[2L].parseDecimalInteger
			]
		} {
			self.error('parseQualifiedMethodName')
		}
	}

}
