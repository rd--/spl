+String {

	declareTrait { :traitName :packageName |
		<primitive:
		const p1 = sl.primitiveValue(_traitName);
		const p2 = sl.primitiveValue(_packageName);
		sl.declareTrait(p1, p2);
		>
		nil
	}

	declareType { :typeName :isHostType :packageName :traitNameList :slotNameList :uncheckedConstructorTypeOrTraitName |
		<primitive:
		const p1 = sl.primitiveValue(_typeName);
		const p2 = sl.primitiveValue(_isHostType);
		const p3 = sl.primitiveValue(_packageName);
		const p4 = sl.primitiveValue(_traitNameList);
		const p5 = sl.primitiveValue(_slotNameList);
		const p6 = sl.primitiveValue(_uncheckedConstructorTypeOrTraitName);
		sl.declareType(p1, p2, p3, p4, p5, p6);
		>
		nil
	}

	readLocalBinaryFile { :fileName |
		<primitive:
		const p1 = sl.primitiveValue(_fileName);
		return _Promise(sl.readLocalBinaryFile(p1));
		>
	}

}

+List {

	declareMethodList { :typeOrTraitNameList :packageName :methodDefinitionList |
		<primitive:
		const p1 = sl.primitiveValue(_typeOrTraitNameList);
		const p2 = sl.primitiveValue(_packageName);
		const p3 = sl.primitiveValue(_methodDefinitionList);
		sl.declareMethodList(p1, p2, p3);
		>
		nil
	}

	loadPackageSequence { :packageNameList |
		<primitive:
		const p1 = sl.primitiveValue(_packageNameList);
		return _Promise(sl.loadPackageSequence(p1));
		>
	}

	readLocalPackages { :qualifiedPackageNameList |
		<primitive:
		const p1 = sl.primitiveValue(_qualifiedPackageNameList);
		return _Promise(sl.readLocalPackages(p1));
		>
	}


}
