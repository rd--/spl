/* Requires: LibraryItem */

SuperColliderProgramIndex : [Object] {

	| programList | <List>

	[Tree, superColliderProgramIndexToTree] { :self |
		Tree(
			'SuperColliderProgramIndex',
			self.categories.collect { :category |
				Tree(
					category,
					self.authors(category).collect { :author |
						Tree(
							author,
							self.names(category, author).collect { :name |
								Tree(name, [])
							}
						)
					}
				)
			}
		)
	}

	authors { :self :category |
		self.programList.select { :each |
			each[1] = category
		}
		.collect(second/1)
		.copyWithoutIdenticalElements
		.sort
	}

	categories { :self |
		self
		.programList
		.collect(first/1)
		.copyWithoutIdenticalElements
		.sort
	}

	names { :self :category :author |
		self.programList.select { :each |
			each[1] = category & {
				each[2] = author
			}
		}.collect(third/1).sort
	}

	randomElement { :self |
		self.programList.randomChoice(system, [])
	}

	size { :self |
		self.programList.size
	}

}

+List {

	SuperColliderProgramIndex { :self |
		uncheckedSuperColliderProgramIndex(self)
	}

}

+String {

	parseSuperColliderProgramIndex { :self |
		let re = RegularExpression(' - |/');
		SuperColliderProgramIndex(
			self.lines.select(isNotEmpty/1).collect { :each |
				re.split(
					each.replaceString('.sp', '')
				).assertIsOfSize(3)
			}
		)
	}

}

+System {

	superColliderProgramIndex { :self |
		self.requireLibraryItem('SuperColliderProgramIndex')
	}

	superColliderProgramOracle { :self |
		self.requireLibraryItem('SuperColliderProgramOracle')
	}

}

LibraryItem(
	name: 'SuperColliderProgramIndex',
	category: 'Music/Synthesis',
	url: 'https://rohandrape.net/sw/jssc3/text/SmallHoursPrograms.text',
	mimeType: 'text/plain',
	parser: parseSuperColliderProgramIndex/1
)

LibraryItem(
	name: 'SuperColliderProgramOracle',
	category: 'Music/Synthesis',
	url: 'https://rohandrape.net/sw/jssc3/text/SmallHoursOracle.text',
	mimeType: 'text/plain',
	parser: parseSuperColliderProgramIndex/1
)
