+System {

	currentWorkingDirectory { :unused |
		<primitive:
		return _String(host.currentWorkingDirectory());
		>
	}

	currentWorkingDirectory { :unused :aPath |
		<primitive:
		const b = sl.primitiveValue(_aPath);
		host.changeCurrentWorkingDirectory(b);
		>
		aPath
	}

	environmentVariable { :unused :name |
		<primitive:
		const b = sl.primitiveValue(_name);
		const r = host.environmentVariableGet(b);
		return sl.isJsString(r) ? _String(r) : _nil;
		>
	}

	environmentVariable! { :unused :name :aString |
		<primitive:
		const b = sl.primitiveValue(_name);
		const c = sl.primitiveValue(_aString);
		return host.environmentVariableSet(b, c);
		>
	}

	environmentVariables { :unused |
		<primitive:
		return _Record(host.environmentVariables());
		>
	}

	exit { :unused :exitCode |
		<primitive:
		const b = sl.primitiveValue(_exitCode);
		host.exit(Number(b));
		>
		nil
	}

	hostName { :unused |
		<primitive:
		return _String(host.hostName());
		>
	}

	instructionSetArchitecture { :unused |
		<primitive:
		return _String(host.instructionSetArchitecture());
		>
	}

	operatingSystem { :unused |
		<primitive:
		return _String(host.operatingSystem());
		>
	}

	uncheckedSystemCommand { :unused :commandName :arguments |
		<primitive:
		const b = sl.primitiveValue(_commandName);
		const c = sl.primitiveValue(_arguments);
		return _Record(host.systemCommand(b, c));
		>
	}

	scriptArguments { :unused |
		<primitive:
		return sl.slStringList(Deno.args);
		>
	}

	systemCommand { :self :commandName String :arguments List |
		self.uncheckedSystemCommand(commandName, arguments)
	}

}
