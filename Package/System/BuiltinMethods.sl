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

	readLocalBinaryFile { :fileName |
		<primitive:
		return sl.readLocalBinaryFile(
			fileName
		)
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

	loadPackageSequence { :packageNameList |
		<primitive:
		return sl.loadPackageSequence(
			packageNameList
		)
		>
	}

	readLocalPackages { :qualifiedPackageNameList |
		<primitive:
		return sl.readLocalPackages(
			qualifiedPackageNameList
		)
		>
	}


}
