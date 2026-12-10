playing
noteOff: aKey channel: aChannel

	((keysDown at: aChannel) includes: aKey) ifFalse: [ ^ self ].
	(keysDown at: aChannel) remove: aKey.
	announcer announce: (MIDIKeyReleased key: aKey channel: aChannel velocity: 0)