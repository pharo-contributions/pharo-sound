tests
testRepeatedNoteOnAnnouncesOnce

	2 timesRepeat: [ state processMessage: (MIDINoteOn key: 60 velocity: 100 channel: 1) ].
	self assert: changes size equals: 1.
	self assert: changes first velocity equals: 100