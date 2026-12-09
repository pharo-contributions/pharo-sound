tests
testSysExRoundTrips

	| message |
	message := MIDIMessage fromBytes: #[ 16rF0 1 2 3 16rF7 ].
	self assert: message class identicalTo: MIDISysEx.
	self assert: message data equals: #[ 1 2 3 ].
	self assert: (MIDISysEx data: #[ 1 2 3 ]) equals: message