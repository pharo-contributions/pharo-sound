tests
testNoteOnWithVelocityZeroIsNoteOff

	| message |
	message := MIDIMessage fromBytes: #[ 16r91 60 0 ].
	self assert: message class identicalTo: MIDINoteOff.
	self assert: message isNoteOff.
	self deny: message isNoteOn.
	self assert: message bytes equals: #[ 16r91 60 0 ].
	self assert: message channel equals: 2