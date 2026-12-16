+System {

	currentWorkingDirectory { :unused |
		<primitive:	/* (System) -> String */
		return host.currentWorkingDirectory();
		>
	}

	currentWorkingDirectory { :unused :aPath |
		<primitive:
		const p2 = _aPath;
		host.changeCurrentWorkingDirectory(p2);
		>
		aPath
	}

	environmentVariable { :unused :name |
		<primitive:	/* (System, String) -> String|Nil */
		const p2 = _name;
		return host.environmentVariableGet(p2);
		>
	}

	environmentVariable! { :unused :name :aString |
		<primitive:
		const p2 = _name;
		const p3 = _aString;
		return host.environmentVariableSet(p2, p3);
		>
	}

	environmentVariables { :unused |
		<primitive:	/* (System) -> Record */
		return host.environmentVariables();
		>
	}

	exit { :unused :exitCode |
		<primitive:	/* (System, Integer) -> Nil */
		const p2 = _exitCode;
		host.exit(Number(p2));
		>
		nil
	}

	hostName { :unused |
		<primitive:	/* (System) -> String */
		return host.hostName();
		>
	}

	instructionSetArchitecture { :unused |
		<primitive:	/* (System) -> String */
		return host.instructionSetArchitecture();
		>
	}

	operatingSystem { :unused |
		<primitive:	/* (System) -> String */
		return host.operatingSystem();
		>
	}

	scriptArguments { :unused |
		<primitive:	/* (System) -> String[] */
		return Deno.args;
		>
	}

	systemCommand { :self :commandName String :arguments List |
		self.uncheckedSystemCommand(commandName, arguments)
	}

	uncheckedSystemCommand { :unused :commandName :arguments |
		<primitive:	/* (System) -> Record */
		const p2 = _commandName;
		const p3 = _arguments;
		return host.systemCommand(p2, p3);
		>
	}

}
