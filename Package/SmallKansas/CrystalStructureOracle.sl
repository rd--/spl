CrystalStructureOracle : [Object, SmallKansan] {

	openIn { :self :smallKansas :event |
		system.requestLibraryItem(
			'LeitnerCrystalStructureCatalogue'
		).then { :leitnerCatalogue |
			let cls = leitnerCatalogue.randomElement;
			let prj/1 = 'CabinetOblique'.namedAxonometricProjection(1/6.pi).unaryFunction;
			smallKansas.SvgViewer(
				'Cls - ' ++ cls.name,
				cls.asSvgElement(12.0) { :each |
					prj(each).first(2L)
				},
				event
			)
		}
	}

}
