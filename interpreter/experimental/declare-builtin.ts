type FunctionType = (...args: unknown[]) => unknown;

declare global {
	var _nil: null;
	var _true: true;
	var _false: false;
	var _ByteArray: (x: Uint8Array) => Uint8Array;
	var _Boolean: (x: boolean) => boolean;
	var _Error: (x: Error) => Error;
	var _Float: (x: number) => number;
	var _Function: (x: FunctionType) => FunctionType;
	var _Integer: (x: bigint) => bigint;
	var _List: (x: Array<any>) => Array<any>;
	var _Map: (x: Map<any, any>) => Map<any, any>;
	var _Promise: (x: Promise<any>) => Promise<any>;
	var _Record: (x: Record<string, any>) => Record<string, any>;
	var _Response: (x: Response) => Response;
	var _String: (x: string) => string;
}
