import * as evaluate from './evaluate.ts';
import * as host from './host.ts';
import * as kernel from './kernel.ts';
import * as load from './load.ts';
import * as rewrite from './rewrite-shared.ts';
import * as rewriteCore from './rewrite-core-to-js.ts';

export function evaluateFile(
	fileName: string,
	packageName: string,
): Promise<unknown> {
	// console.debug(`evaluateFile: ${fileName} ${packageName}`);
	return host.readTextFileAsync(fileName).then(
		function (text) {
			return evaluate.evaluateFor(packageName, text);
		},
	);
}

export function rewriteFile(fileName: string): Promise<string> {
	// console.debug(`rewriteFile: ${fileName}`);
	return host.readTextFileAsync(fileName).then(
		rewriteCore.rewriteSlToJs,
	);
}

export function readLocalBinaryFile(
	fileName: string,
): Promise<Uint8Array> {
	const resolvedFileName = load.resolveFileName(fileName);
	// console.debug('readLocalBinaryFile', fileName, resolvedFileName);
	return host.readBinaryFileAsync(resolvedFileName);
}

// Fetch files asynchronously, store at packageIndex
export async function readLocalPackages(
	qualifiedPackageNameList: string[],
): Promise<void> {
	const packageArray = await kernel.initializeLocalPackages(
		qualifiedPackageNameList,
	);
	const resolvedFileNameArray: string[] = [];
	packageArray.forEach((pkg) => {
		const resolvedFileName = load.resolveFileName(load.packageFileName(pkg));
		resolvedFileNameArray.push(resolvedFileName);
	});
	const fetchedTextArray = await Promise.all(
		resolvedFileNameArray.map(function (fileName: string) {
			return host.readTextFileAsync(fileName);
		}),
	);
	fetchedTextArray.map(function (text, index) {
		packageArray[index].text = text;
		// Note: requires will be empty for pre-compiled
		packageArray[index].requires = kernel.parsePackageRequires(text);
	});
}

export function addLoadFileBuiltinMethods(): void {
	kernel.addMethodToExistingType(
		'List',
		'Kernel',
		new kernel.MethodDefinition(
			['readLocalPackages'],
			['qualifiedPackageNameList'],
			rewrite.encodeStringBase64('<primitive: package reader>'),
			readLocalPackages,
		)
	);
	/*
	kernel.addMethodToExistingType(
		'String',
		'Kernel',
		['readLocalBinaryFile'],
		['fileName'],
		readLocalBinaryFile,
		'<primitive: file reader>',
	);
	*/
}
