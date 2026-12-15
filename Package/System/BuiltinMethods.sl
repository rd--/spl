+String {

	declareTrait { :traitName :packageName |
		<primitive:
		/* console.debug('BuiltinMethods.sl>>declareTrait'); */
		const p1 = sl.primitiveValue(_traitName);
		const p2 = sl.primitiveValue(_packageName);
		sl.declareTrait(p1, p2);
		>
		nil
	}

	declareType { :typeName :isHostType :packageName :traitNameList :slotNameList :uncheckedConstructorTypeOrTraitName |
		<primitive:
		/* console.debug('BuiltinMethods.sl>>declareType'); */
		const p1 = sl.primitiveValue(_typeName);
		const p2 = sl.primitiveValue(_isHostType);
		const p3 = sl.primitiveValue(_packageName);
		const p4 = sl.primitiveValue(_traitNameList).map(sl.primitiveValue);
		const p5 = sl.primitiveValue(_slotNameList).map(sl.primitiveValue);
		const p6 = sl.primitiveValue(_uncheckedConstructorTypeOrTraitName);
		sl.declareType(p1, p2, p3, p4, p5, p6);
		>
		nil
	}

	readLocalBinaryFile { :fileName |
		<primitive:
		/* console.debug('BuiltinMethods.sl>>readLocalBinaryFile'); */
		const p1 = sl.primitiveValue(_fileName);
		return _Promise(sl.readLocalBinaryFile(p1));
		>
	}

}

+List {

	declareMethodList { :typeOrTraitNameList :packageName :methodDefinitionList |
		<primitive:
		/* console.debug('BuiltinMethods.sl>>declareMethodList'); */
		const p1 = sl.primitiveValue(_typeOrTraitNameList);
		const p2 = sl.primitiveValue(_packageName);
		const p3 = sl.primitiveValue(_methodDefinitionList);
		sl.declareMethodList(
			p1.map((x) => sl.primitiveValue(x)),
			p2,
			p3.map(
				function(x) {
					const [q1, q2, q3, q4] = sl.primitiveValue(x);
					return [
						sl.primitiveValue(q1).map((y) => sl.primitiveValue(y)),
						sl.primitiveValue(q2).map((y) => sl.primitiveValue(y)),
						sl.primitiveValue(q3),
						sl.primitiveValue(q4)
					];
				}
			)
		);
		>
		nil
	}

	loadPackageSequence { :packageNameList |
		<primitive:
		/* console.debug('BuiltinMethods.sl>>loadPackageSequence'); */
		const p1 = sl.primitiveValue(_packageNameList).map(sl.primitiveValue);
		sl.loadPackageSequence(p1);
		>
		nil
	}

	readLocalPackages { :qualifiedPackageNameList |
		<primitive:
		/* console.debug('BuiltinMethods.sl>>readLocalPackages'); */
		const p1 = sl.primitiveValue(_qualifiedPackageNameList).map(sl.primitiveValue);
		return _Promise(sl.readLocalPackages(p1));
		>
	}


}
