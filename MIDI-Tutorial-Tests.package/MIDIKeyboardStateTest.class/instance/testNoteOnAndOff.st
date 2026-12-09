tests
testNoteOnAndOff

	state processMessage: (MIDINoteOn key: 60 velocity: 100 channel: 1).
	self assert: (state isNoteOn: 60 channel: 1).
	self deny: (state isNoteOn: 60 channel: 2).
	state processMessage: (MIDINoteOff key: 60 channel: 1).
	self deny: (state isNoteOnForAnyChannel: 60).
	self assert: (changes collect: [ :each | each class ]) asArray equals: {
			MIDIKeyPressed.
			MIDIKeyReleased }