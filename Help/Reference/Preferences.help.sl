# Preferences

Persistent system configuration.
A preferences files is loaded during system startup.
Preferences are stored as a `Record` in the system cache,
and can be accessed at `system.preferences`:

```
>>> system.preferences
>>> .isRecord
true
```

To read a preference,
providing a default value in case it does not exist,
use `preference`:

```
>>> system.preference(
>>> 	['ScSynth' 'Protocol'],
>>> 	'Udp'
>>> )
'Udp'
```

To write a preference,
constructing any intermediate records as required,
use `preference!`:

```
>>> system.preference!(
>>> 	[
>>> 		'ScSynth'
>>> 		'Outputs'
>>> 		'Main'
>>> 		'NumberOfChannels'
>>> 	],
>>> 	2
>>> )
2
```

By convention preferences are named using _PascalCase_,
and preference paths are written like file paths,
for instance as _ScSynth/Protocol_.

* * *

See also: readPreference, writePreference
