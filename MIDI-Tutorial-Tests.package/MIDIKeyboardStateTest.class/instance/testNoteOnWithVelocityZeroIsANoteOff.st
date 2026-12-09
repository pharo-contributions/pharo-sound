tests
testNoteOnWithVelocityZeroIsANoteOff

	state processMessage: (MIDINoteOn key: 60 velocity: 100 channel: 1).
	state processMessage: (MIDIMessage fromBytes: #[ 16r90 60 0 ]).
	self deny: (state isNoteOn: 60 channel: 1)