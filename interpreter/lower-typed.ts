/***** Lower Sl to Js value ******/

type SlType<T> = object & { primitiveValue: T };

export function primitiveValue<T>(x: SlType<T>): T {
	return x.primitiveValue;
}
