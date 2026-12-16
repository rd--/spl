/***** Lift Js to Sl value ; Opaque object (primitive use only) ******/

export function slOpaqueObject(x: unknown, _origin: string): unknown {
	// console.log(`opaqueObject: ${origin} => ${x}`);
	return x;
}

export function opaqueValue<T>(x: T): T {
	// console.log(`opaqueValue: ${x}`);
	return x;
}
