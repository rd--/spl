import * as evaluate from './evaluate.ts';
import * as host from './host.ts';
import * as kernel from './kernel.ts';
import * as load from './load.ts';
import * as rewrite from './rewrite-core-to-js.ts';
import * as utility from './utilities.ts';

export function evaluateFile(
	fileName: string,
	packageName: string,
): Promise<unknown> {
	// console.debug(`fileio.ts>>evaluateFile: ${fileName} ${packageName}`);
	return host.readTextFileAsync(fileName).then(
		function (text) {
			return evaluate.evaluateFor(packageName, text);
		},
	);
}

export function rewriteFile(fileName: string): Promise<string> {
	// console.debug(`fileio.ts>>rewriteFile: ${fileName}`);
	return host.readTextFileAsync(fileName).then(
		rewrite.rewriteSlToJs,
	);
}

export function readLocalBinaryFile(
	fileName: string,
): Promise<Uint8Array> {
	const resolvedFileName = load.resolveFileName(fileName);
	// console.debug('filio.ts>>readLocalBinaryFile', fileName, resolvedFileName);
	return host.readBinaryFileAsync(resolvedFileName);
}

// Fetch files asynchronously, store at packageIndex
export async function readLocalPackages(
	qualifiedPackageNameList: string[],
): Promise<void> {
	// console.debug('fileio.ts>>readLocalPackages');
	const packageArray = await kernel.initializeLocalPackages(
		qualifiedPackageNameList,
	);
	const resolvedFileNameArray: string[] = [];
	packageArray.forEach(
		(pkg) => {
			const resolvedFileName = load.resolveFileName(load.packageFileName(pkg));
			resolvedFileNameArray.push(resolvedFileName);
		}
	);
	// console.debug('fileio.ts>>readLocalPackages', [resolvedFileNameArray]);
	const fetchedTextArray = await Promise.all(
		resolvedFileNameArray.map(
			(fileName: string) => host.readTextFileAsync(fileName)
		),
	);
	// console.debug('fileio.ts>>readLocalPackages', [fetchedTextArray]);
	fetchedTextArray.forEach(
		function (text, index) {
			packageArray[index].text = text;
			// Note: requires will be empty for pre-compiled
			packageArray[index].requires = kernel.Package.parseRequires(text);
		}
	);
	return fetchedTextArray;
}

export function addLoadFileBuiltinMethods(): void {
	kernel.addMethodToExistingType(
		'List',
		'Kernel',
		new kernel.MethodDefinition(
			['readLocalPackages'],
			['qualifiedPackageNameList'],
			utility.encodeStringBase64('<primitive: package reader>'),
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
