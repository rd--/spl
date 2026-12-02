import * as evaluate from './evaluate.ts';
import * as host from './host.ts';
import * as kernel from './kernel.ts';
import * as load from './load.ts';
import * as rewrite from './rewrite.ts';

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
		rewrite.rewriteSlToJs,
	);
}

export function primitiveReadLocalBinaryFile(
	fileName: string,
): Promise<Uint8Array> {
	const resolvedFileName = load.resolveFileName(fileName);
	// console.debug('primitiveReadLocalBinaryFile', fileName, resolvedFileName);
	return host.readBinaryFileAsync(resolvedFileName);
}

// Fetch files asynchronously, store at packageIndex
export async function primitiveReadLocalPackages(
	qualifiedPackageNames: string[],
): Promise<void> {
	const packageArray = await kernel.initializeLocalPackages(
		qualifiedPackageNames,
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

export function addLoadFileMethods(): void {
	kernel.addMethodToExistingType(
		'List',
		'Kernel',
		['primitiveReadLocalPackages'],
		['self'],
		primitiveReadLocalPackages,
		'<primitive: package reader>',
	);
	kernel.addMethodToExistingType(
		'List',
		'Kernel',
		['primitiveLoadPackageSequence'],
		['self'],
		kernel.primitiveLoadPackageSequence,
		'<primitive: package loader>',
	);
	kernel.addMethodToExistingType(
		'String',
		'Kernel',
		['primitiveReadLocalBinaryFile'],
		['self'],
		primitiveReadLocalBinaryFile,
		'<primitive: file reader>',
	);
}
