+String {

	declareTrait { :traitName :packageName |
		<primitive:
		const p1 = _traitName;
		const p2 = _packageName;
		sl.declareTrait(p1, p2);
		>
		nil
	}

	declareType { :typeName :isHostType :packageName :traitNameList :slotNameList :uncheckedConstructorTypeOrTraitName |
		<primitive:
		const p1 = _typeName;
		const p2 = _isHostType;
		const p3 = _packageName;
		const p4 = _traitNameList;
		const p5 = _slotNameList;
		const p6 = _uncheckedConstructorTypeOrTraitName;
		sl.declareType(p1, p2, p3, p4, p5, p6);
		>
		nil
	}

	readLocalBinaryFile { :fileName |
		<primitive:	/* (String) -> Promise */
		const p1 = _fileName;
		return sl.readLocalBinaryFile(p1);
		>
	}

}

+List {

	declareMethodList { :typeOrTraitNameList :packageName :methodDefinitionList |
		<primitive:
		const p1 = _typeOrTraitNameList;
		const p2 = _packageName;
		const p3 = _methodDefinitionList;
		sl.declareMethodList(p1, p2, p3);
		>
		nil
	}

	loadPackageSequence { :packageNameList |
		<primitive:	/* (String[]) -> Nil */
		const p1 = _packageNameList;
		sl.loadPackageSequence(p1);
		>
		nil
	}

	readLocalPackages { :qualifiedPackageNameList |
		<primitive: 	/* (String[]) -> Promise */
		const p1 = _qualifiedPackageNameList;
		return sl.readLocalPackages(p1);
		>
	}


}
