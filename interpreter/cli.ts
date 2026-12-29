// Cli = Command Line Interface

import { type Args, parseArgs } from 'jsr:@std/cli/parse-args';

import * as commonmark from 'npm:commonmark@0.31.0';

import { osc } from './libraries/scsynth-wasm-builds/lib/ext/osc.js';
import FFT from './libraries/scsynth-wasm-builds/lib/ext/fft.js';
// import * as commonmark from './libraries/scsynth-wasm-builds/lib/ext/commonmark.js';

import * as sc from './libraries/jssc3/ts/jssc3.ts'; // NB. not sc3.ts
import * as scTcp from './libraries/jssc3/ts/sc3/scSynthTcp.ts';
import * as scUdp from './libraries/jssc3/ts/sc3/scSynthUdp.ts';
import * as tcp from './libraries/jssc3/ts/kernel/tcp.ts';

import * as evaluate from './evaluate.ts';
import * as fileio from './fileio.ts';
import * as host from './host.ts';
import * as kernel from './kernel.ts';
import * as load from './load.ts';
import * as repl from './repl.ts';
import * as sl from './sl.ts';
import * as rewrite from './rewrite.ts';
import * as utility from './utilities.ts';

declare global {
	var commonmark: Record<string, any>;
	var fft: Record<string, any>;
	var globalScSynth: sc.ScSynth;
	var host: Record<string, any>;
	var osc: Record<string, any>;
	var sc: Record<string, unknown>;
	var sl: Record<string, any>;
}

globalThis['commonmark'] = commonmark;
globalThis['fft'] = FFT;
globalThis['host'] = host;
globalThis['osc'] = osc;
globalThis['sc'] = sc;
globalThis['sl'] = sl;

function help(): void {
	console.log('spl');
	console.log('  replPerLine --dir=splPath [--lib=library ...]');
	console.log('  cacheRewriteFile fileName ...');
	console.log('  runFile fileName --dir=splPath [--lib=library ...]');
	console.log('  sc playFile --dir=splPath');
	console.log('  sc tcpServer --port=portNumber --dir=splPath');
	console.log('    --verbose');
	console.log(`    SplDirectory=${utility.getSplDirectory()}`);
	console.log(`    ScProtocol=Tcp`);
	console.log(`    ScHostname=127.0.0.1`);
	console.log(`    ScPort=57110`);
}

function cacheRewriteFile(
	slFileName: string,
): void {
	const packageName = utility.pathWithoutAnyExtension(
		utility.pathBaseName(slFileName),
	);
	const jsFileName = '../.cache/' + packageName + '.js';
	const slMtime = host.modificationTimeSync(slFileName);
	const jsMtime = host.modificationTimeSync(jsFileName);
	if (jsMtime < slMtime) {
		const slText = host.readTextFileSync(slFileName);
		console.log(
			'cli.ts>>cacheRewriteFile',
			slFileName,
			packageName,
			jsFileName,
		);
		const jsText = rewrite.rewriteSlToJsFor(packageName, slText);
		host.writeTextFileSync(jsFileName, jsText);
	}
}

function cacheRewriteFileSequence(
	fileNameSequence: string[],
): void {
	for (const fileName of fileNameSequence) {
		// console.debug(`cli.ts>>cacheRewriteFileSequence: ${fileName}`);
		cacheRewriteFile(fileName);
	}
}

async function scSynthFromEnvironmentVariables(): Promise<sc.ScSynth> {
	const protocol: string = host.environmentVariableGet('ScProtocol') || 'Udp';
	const hostname: string = host.environmentVariableGet('ScHostname') ||
		'127.0.0.1';
	const port: number = Number(host.environmentVariableGet('ScPort') || '57110');
	console.debug(
		'cli.ts: scSynthFromEnvironmentVariables (await)',
		protocol,
		hostname,
		port,
	);
	if (protocol == 'Tcp') {
		return await scTcp.ScSynthTcp(hostname, port);
	} else {
		return Promise.resolve(scUdp.ScSynthUdp(hostname, port));
	}
}

async function loadSpl(
	opt: Args,
	lib: string[],
): Promise<void> {
	const splDirectory = opt.dir || utility.getSplDirectory() || '../';
	const packageNameList = ['Kernel'].concat(lib);
	console.log(`cli.ts>>loadSpl: ${splDirectory}, ${packageNameList}`);
	fileio.addLoadFileBuiltinMethods();
	kernel.addKernelBuiltinMethods();
	kernel.assignGlobals();
	load.setSplDir(splDirectory);
	await fileio.evaluateFile(
		'*cli.ts>>loadSpl*',
		splDirectory + '/Package/Meta/PackageIndex.sl',
	);
	kernel.loadPackageSequence(packageNameList);
	if (packageNameList.includes('SuperColliderLibrary')) {
		const cliScSynth = await scSynthFromEnvironmentVariables();
		globalThis['globalScSynth'] = cliScSynth;
	}
}

async function replPerLine(
	opt: Args,
): Promise<void> {
	await loadSpl(opt, opt.lib);
	repl.perLine(opt.verbose);
}

async function runFile(
	fileName: string,
	opt: Args,
): Promise<void> {
	await loadSpl(opt, opt.lib);
	const answer = await fileio.evaluateFile(
		'*cli.ts>>runFile*',
		fileName,
	);
	console.log(answer);
	if (opt.exit) {
		host.exit(0);
	}
}

function evaluateInteractive(
	text: string,
): unknown {
}

function scEvalText(splText: string): unknown {
	try {
		const answer = evaluate.evaluateForSignalling('*Interactive*', splText);
		console.log('cls.ts>>scEvalText', _printString_1(answer));
		return answer;
	} catch (err) {
		console.error('cli.ts>>scEvalText: error', err);
	}
}

async function scEvalFile(fileName: string): Promise<unknown> {
	const splText = await host.readTextFileAsync(fileName);
	return scEvalText(splText);
}

async function scPlayFile(fileName: string): Promise<void> {
	const splText = await host.readTextFileAsync(fileName);
	scEvalText(`let f = { ${splText} }; f().play`);
}

function scTcpServer(
	portNumber: number,
): void {
	// console.debug(`cli.ts>>scTcpServer: ${portNumber}`);
	const hostname = '0.0.0.0'; /* 127.0.0.1 */
	tcp.tcpServer(
		hostname,
		portNumber,
		function (_unusedConnection, _unusedAddress, datagram) {
			// console.debug(`cli.ts>>scTcpServer: ${datagram}`);
			const datagramText = new TextDecoder().decode(datagram);
			if (datagramText.trim().length > 0) {
				// console.debug(`cli.ts>>scTcpServer: datagramText: '${datagramText}`);
				try {
					const message = JSON.parse(datagramText);
					// console.debug(`cli.ts>>scTcpServer: recv: ${datagram}: ${message}`);
					switch (message.command) {
						case 'evalText':
							scEvalText(message.text);
							break;
						case 'evalFile':
							scEvalFile(message.fileName);
							break;
						case 'playFile':
							scPlayFile(message.fileName);
							break;
						default:
							console.warn(`scTcpServer: unknown command: ${message.command}`);
							break;
					}
				} catch (err) {
					console.error(
						`scTcpServer: message: '${datagramText}', err: ${
							sc.errorMessage(err)
						}`,
					);
				}
			}
		},
	);
}

async function scCmd(
	cmd: string,
	opt: Args,
): Promise<void> {
	await loadSpl(opt, ['StandardLibrary', 'SuperColliderLibrary']);
	switch (cmd) {
		case 'playFile':
			scPlayFile(<string> opt._[2]);
			break;
		case 'tcpServer':
			scTcpServer(Number(opt.port));
			break;
		default:
			help();
			break;
	}
}

async function cli(): Promise<void> {
	const args = parseArgs(
		Deno.args,
		{
			boolean: ['exit', 'verbose'],
			collect: ['lib'],
			string: ['dir', 'port'],
		},
	);
	if (args._.length < 1) {
		help();
		host.exit(1);
	} else {
		switch (args._[0]) {
			case 'replPerLine':
				replPerLine(args);
				break;
			case 'cacheRewriteFile':
				await cacheRewriteFileSequence(<string[]> args._.slice(1));
				host.exit(0);
				break;
			case 'runFile':
				runFile(<string> args._[1], args);
				break;
			case 'sc':
				scCmd(<string> args._[1], args);
				break;
			case 'help':
				help();
				host.exit(0);
				break;
			default:
				help();
				host.exit(1);
				break;
		}
	}
}

await cli();
