MethodInformation! : [Object] {

	arity { :self |
		<primitive:
		const a = sl.primitiveValue(_self);
		return _Integer(a.arity);
		>
	}

	name { :self |
		<primitive:
		const a = sl.primitiveValue(_self);
		return _String(a.name);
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
		return _String(a.packageName);
		>
	}

	parameterNames { :self |
		<primitive:
		const p1 = sl.primitiveValue(_self);
		return sl.slStringList(p1.parameterNameList);
		>
	}

	pseudoSlotNameList { :self |
		['name', 'packageName', 'parameterNames', 'sourceCode', 'origin']
	}

	sourceCode { :self |
		<primitive:
		const a = sl.primitiveValue(_self);
		return _String(a.sourceCode);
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
		return _Function(a.compiledFunction);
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
