type SlType = object & { typeName: string };

export function typeName(x: SlType): string {
	return x.typeName;
}
