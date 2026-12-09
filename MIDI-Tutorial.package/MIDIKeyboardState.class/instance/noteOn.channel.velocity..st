playing
noteOn: aKey channel: aChannel velocity: aVelocity

	((keysDown at: aChannel) includes: aKey) ifTrue: [ ^ self ].
	(keysDown at: aChannel) add: aKey.
	announcer announce: (MIDIKeyPressed key: aKey channel: aChannel velocity: aVelocity)