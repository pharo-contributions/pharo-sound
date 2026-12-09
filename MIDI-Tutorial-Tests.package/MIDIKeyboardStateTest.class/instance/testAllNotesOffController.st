tests
testAllNotesOffController

	state processMessage: (MIDINoteOn key: 60 velocity: 100 channel: 3).
	state processMessage: (MIDINoteOn key: 64 velocity: 100 channel: 3).
	state processMessage: (MIDINoteOn key: 67 velocity: 100 channel: 4).
	state processMessage: (MIDIControlChange allNotesOff: 3).
	self assert: (state keysDownOnChannel: 3) isEmpty.
	self assert: (state keysDownOnChannel: 4) equals: #( 67 )