/* Requires: LibraryItem */

HelpIndex : [Object] {

	| helpFileList | <List>

	fetch { :self :path |
		path.ifNotNil {
			let url = self.urlFor(path[1], path[2]);
			self.notify('fetch: ' ++ path.stringIntercalate('/'));
			url.fetchTextWithDefault('*Fetch Failed*')
		}
	}

	fetchFor { :self :topic |
		self.fetch(self.find(topic))
	}

	find { :self :topic |
		self.helpFileList.detectIfNone { :each |
			each.second = topic
		} {
			self.warning('HelpIndex>>find: no help for: ' ++ topic);
			nil
		}
	}

	kind { :unused |
		['Guide', 'Reference', 'Terse']
	}

	names { :self :kind |
		self.helpFileList.select { :each |
			each.first = kind
		}.collect(second/1).sort!
	}

	size { :self |
		self.helpFileList.size
	}

	urlFor { :unused :kind :name |
		[
			'./lib/spl/Help/',
			kind,
			'/',
			name,
			'.help.sl'
		].stringCatenate
	}

}

+List {

	HelpIndex { :self |
		uncheckedHelpIndex(self)
	}

}

+System {

	helpIndex { :self |
		self.requireLibraryItem('HelpIndex')
	}

}

LibraryItem(
	name: 'HelpIndex',
	category: 'System/Help',
	url: 'https://rohandrape.net/sw/spl/Help/Index.text',
	mimeType: 'text/plain',
	parser: { :text |
		text
		.lines
		.select(isNotEmpty/1)
		.collect { :each |
			let [kind, name] = each.replaceString('.help.sl', '').splitOn('/');
			[kind, name]
		}.HelpIndex
	}
)
