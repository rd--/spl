export function deleteUnderscores(x: string): string {
	return x.replaceAll('_', '');
}

export function deleteLeadingZeroes(x: string): string {
	return x.replace(/^0+(?!\.|$)/, '');
}

export function mapJoin<T>(
	x: T[],
	f: (y: T) => string,
	s: string,
): string {
	return x.map(f).join(s);
}

export function commaList<T>(x: T[], f: (y: T) => string): string {
	return mapJoin(x, f, ', ');
}


export function dropFirstLetter(x: string): string {
	return x.substring(1);
}

export function dropLastLetter(x: string): string {
	return x.substring(0, x.length - 1);
}

export function dropFirstAndLastLetters(x: string): string {
	return x.substring(1, x.length - 1);
}

export function simplifyIntegerDigits(x: string): string {
	return deleteLeadingZeroes(
		deleteUnderscores(x),
	);
}

export function encodeStringBase64(x: string): string {
	const byteArray = new TextEncoder().encode(
		x.normalize('NFC'),
	);
	return byteArray.toBase64(
		{
			alphabet: 'base64',
			omitPadding: false,
		},
	);
}

export function decodeStringBase64(x: string): string {
	const byteArray = Uint8Array.fromBase64(
		x,
		{
			alphabet: 'base64',
			lastChunkHandling: 'strict',
		},
	);
	return new TextDecoder('utf-8')
		.decode(byteArray)
		.normalize('NFC');
}

export function isSplArityQualifiedName(s: string): boolean {
	return s.includes('/');
}

// Trait names being with an ampersand (@T)
export function isSplTraitName(x: string): boolean {
	// console.debug('utilities.ts>>isSplTraitName', [x]);
	return x.startsWith('@');
}
