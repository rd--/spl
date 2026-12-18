import * as preferences from './preferences.ts';

const cliPreferences = await preferences.readSplPreferences();
sl.system.cache.set('preferences', cliPreferences);

async function scSynthFromPreferences(
	splPreferences: preferences.Preferences,
): Promise<sc.ScSynth> {
	const pref = preferences.preferencesRead(splPreferences, 'ScSynth');
	const protocol: string = pref['Protocol'];
	const hostname: string = pref['Hostname'];
	const port: number = pref['Port'];
	console.debug(
		'cli: scSynthFromPreferences (await)',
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

/*
echo '{"command": "evalText", "text": "{ SinOsc(440, 0) * 0.1 }.play"}' | netcat -C -q 1 -u 127.0.0.1 3010
echo '{"command": "playFile", "fileName": "/home/rohan/sw/jssc3/help/graph/jmcc-analog-bubbles.stc"}' | netcat -C -q 1 -u 127.0.0.1 3010
*/
