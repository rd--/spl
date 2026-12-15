import * as evaluate from './evaluate.ts';
import * as kernel from './kernel.ts';
import * as utility from './utilities.ts';

export const loader: { splDir: string } = {
	splDir: '',
};

export function setSplDir(directoryName: string): void {
	loader.splDir = directoryName;
}

// Resolve non-absolute file names against loader.splDir.
export function resolveFileName(fileName: string): string {
	const resolvedFileName = fileName[0] === '/'
		? fileName
		: `${loader.splDir}/${fileName}`;
	// console.debug('load>>resolveFileName', [resolvedFileName]);
	return resolvedFileName;
}

export function packageFileName(pkg: kernel.Package): string {
	return pkg.preCompiled
		/* SmallInteger: Integer | Float */
		? ('.cache/integer/' + pkg.name + '.js')
		: ('Package/' + pkg.url);
}

export function readLocalBinaryFile(
	fileName: string,
): Promise<Uint8Array> {
	const resolvedFileName = resolveFileName(fileName);
	// console.debug('load>>readLocalBinaryFile', [fileName, resolvedFileName]);
	return fetch(resolvedFileName).then(
		function (response) {
			return response.arrayBuffer().then(
				function (arrayBuffer) {
					return new Uint8Array(arrayBuffer);
				},
			);
		},
	);
}

export function readLocalTextFileArray(
	fileNameArray: string[],
): Promise<string[]> {
	const resolvedFileNameArray: string[] = [];
	fileNameArray.forEach(function (fileName: string) {
		resolvedFileNameArray.push(resolveFileName(fileName));
	});
	return Promise.all(
		resolvedFileNameArray.map(function (fileName: string): Promise<string> {
			return fetch(fileName, { cache: 'no-cache' }).then((response) =>
				response.text()
			);
		}),
	);
}

// Fetch files asynchronously, store at packageIndex
export async function readLocalPackages(
	qualifiedPackageNameList: string[],
): Promise<void> {
	// console.debug('load>>readLocalPackages', [qualifiedPackageNameList.length]);
	const packageArray = await kernel.initializeLocalPackages(
		qualifiedPackageNameList,
	);
	const fileNameArray: string[] = [];
	packageArray.forEach(function (pkg: kernel.Package) {
		// console.debug('load>>readLocalPackages', pkg.url);
		return fileNameArray.push(packageFileName(pkg));
	});
	const fetchedTextArray = await readLocalTextFileArray(fileNameArray);
	fetchedTextArray.map(function (text, index) {
		packageArray[index].text = text;
		packageArray[index].requires = kernel.Package.parseRequires(text);
	});
}

export function addLoadUrlBuiltinMethods(): void {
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
		['self'],
		readLocalBinaryFile,
		'<primitive: file reader>',
	);
	*/
}

export async function loadUrl(
	packageName: string,
	fileName: string,
): Promise<void> {
	await evaluate.evaluateUrlFor(packageName, resolveFileName(fileName));
}
