+System {

	directoryExists { :self :aString |
		{
			self.fileInformation(aString).at('isDirectory')
		}.ifError { :unusedError |
			false
		}
	}

	fileExists { :self :aString |
		{
			self.fileInformation(aString).at('isFile')
		}.ifError { :unusedError |
			false
		}
	}

	fileInformation { :unused :aString |
		<primitive:	/* (System, String) -> Record */
		const p2 = _aString;
		return host.fileInformationSync(p2);
		>
	}

	makeDirectory { :unused :fileName :allowRecursive :fileMode |
		<primitive:
		const p2 = _fileName;
		const p3 = _allowRecursive;
		const p4 = _fileMode;
		host.makeDirectorySync(p2, p3, p4);
		>
		nil
	}

	modificationTime { :unused :fileName |
		<primitive:	/* (System, String) -> Float */
		const p2 = _fileName;
		return host.modificationTimeSync(p2);
		>
	}

	readBinaryFile { :unused :fileName |
		<primitive:	/* (System, String) -> ByteArray */
		const p2 = _fileName;
		return host.readBinaryFileSync(p2);
		>
	}

	readDirectory { :unused :fileName |
		<primitive:	/* (System, String) -> Record[] */
		const p2 = _fileName;
		return host.readDirectorySync(p2);
		>
	}

	readDirectoryAsync { :unused :fileName |
		<primitive:	/* (System, String) -> Promise */
		const p2 = _fileName;
		return host.readDirectoryAsync(p2);
		>
	}

	readDirectoryFileNames { :self :aString |
		self.readDirectory(aString).select { :each |
			each['isFile']
		}.collect { :each |
			[aString, each['name']].pathJoin
		}
	}

	readDirectoryFileNamesAsync { :self :aString |
		self.readDirectoryAsync(aString).then { :entries |
			entries.select { :each |
				each['isFile']
			}.collect { :each |
				[aString, each['name']].pathJoin
			}
		}
	}

	readTextFile { :unused :fileName |
		<primitive:	/* (System, String) -> String */
		const p2 = _fileName;
		return host.readTextFileSync(p2);
		>
	}

	readTextFileList { :unused :aList |
		<primitive:	/* (System, String) -> String[] */
		const p2 = _aList;
		return host.readTextFileArraySync(p2);
		>
	}

	removeDirectory { :unused :fileName :recursive |
		<primitive:
		const p2 = _fileName;
		const p3 = _recursive;
		host.removeDirectorySync(p2, p3);
		>
		nil
	}

	removeFile { :unused :fileName |
		<primitive:
		const p2 = _fileName;
		host.removeFileSync(p2);
		>
		nil
	}

	temporaryFileName { :unused :prefix :suffix |
		<primitive:	/* (System, String) -> String */
		const p2 = _prefix;
		const p3 = _suffix;
		return host.makeTemporaryFileSync(p2, p3);
		>
	}

	writeBinaryFile { :unused :fileName :aByteArray |
		<primitive:
		const p2 = _fileName;
		const p3 = _aByteArray;
		host.writeBinaryFileSync(p2, p3);
		>
		nil
	}

	writeTextFile { :unused :fileName :aString |
		<primitive:
		const p2 = _fileName;
		const p3 = _aString;
		host.writeTextFileSync(p2, p3);
		>
		nil
	}

}
