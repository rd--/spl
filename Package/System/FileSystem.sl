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
		<primitive:
		const b = sl.primitiveValue(_aString);
		return sl.slRecord(host.fileInformationSync(b));
		>
	}

	makeDirectory { :unused :fileName :allowRecursive :fileMode |
		<primitive:
		const b = sl.primitiveValue(_fileName);
		const c = sl.primitiveValue(_allowRecursive);
		const d = sl.primitiveValue(_fileMode);
		host.makeDirectorySync(b, c, d);
		>
		nil
	}

	modificationTime { :unused :fileName |
		<primitive:
		const b = sl.primitiveValue(_fileName);
		return sl.slFloat(host.modificationTimeSync(b));
		>
	}

	readBinaryFile { :unused :fileName |
		<primitive:
		const b = sl.primitiveValue(_fileName);
		return sl.slByteArray(host.readBinaryFileSync(b));
		>
	}

	readDirectory { :unused :fileName |
		<primitive:
		const b = sl.primitiveValue(_fileName);
		return sl.slRecordList(host.readDirectorySync(b));
		>
	}

	readDirectoryAsync { :unused :fileName |
		<primitive:
		const b = sl.primitiveValue(_fileName);
		return sl.slPromise(host.readDirectoryAsync(b));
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
		<primitive:
		const b = sl.primitiveValue(_fileName);
		return sl.slString(host.readTextFileSync(b));
		>
	}

	readTextFileList { :unused :aList |
		<primitive:
		const b = sl.primitiveValue(_aList);
		return sl.slStringList(host.readTextFileArraySync(b));
		>
	}

	removeDirectory { :unused :fileName :recursive |
		<primitive:
		const b = sl.primitiveValue(_fileName);
		const c = sl.primitiveValue(_recursive);
		host.removeDirectorySync(b, c);
		>
		nil
	}

	removeFile { :unused :fileName |
		<primitive:
		const b = sl.primitiveValue(_fileName);
		host.removeFileSync(b);
		>
		nil
	}

	temporaryFileName { :unused :prefix :suffix |
		<primitive:
		const b = sl.primitiveValue(_prefix);
		const c = sl.primitiveValue(_suffix);
		return sl.slString(host.makeTemporaryFileSync(b, c));
		>
	}

	writeBinaryFile { :unused :fileName :aByteArray |
		<primitive:
		const b = sl.primitiveValue(_fileName);
		const c = sl.primitiveValue(_aByteArray);
		host.writeBinaryFileSync(b, c);
		>
		nil
	}

	writeTextFile { :unused :fileName :aString |
		<primitive:
		const b = sl.primitiveValue(_fileName);
		const c = sl.primitiveValue(_aString);
		host.writeTextFileSync(b, c);
		>
		nil
	}

}
