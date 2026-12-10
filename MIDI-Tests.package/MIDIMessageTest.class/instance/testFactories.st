tests
testFactories

	self assert: (MIDINoteOn key: 60 velocity: 100 channel: 1) bytes equals: #[ 16r90 60 100 ].
	self assert: (MIDINoteOn key: 60 velocity: 100 channel: 16) bytes equals: #[ 16r9F 60 100 ].
	self assert: (MIDINoteOff key: 60 channel: 3) bytes equals: #[ 16r82 60 0 ].
	self assert: (MIDIControlChange allNotesOff: 1) bytes equals: #[ 16rB0 123 0 ].
	self assert: (MIDIProgramChange program: 5 channel: 10) bytes equals: #[ 16rC9 5 ].
	self assert: (MIDIChannelPressure pressure: 9 channel: 1) bytes equals: #[ 16rD0 9 ].
	self assert: (MIDIPolyAftertouch key: 60 pressure: 9 channel: 1) bytes equals: #[ 16rA0 60 9 ].
	self assert: MIDIClock new bytes equals: #[ 16rF8 ].
	self assert: MIDITuneRequest new bytes equals: #[ 16rF6 ].
	self assert: (MIDISongPosition beat: 300) beat equals: 300.
	self assert: (MIDIQuarterFrame sequence: 3 value: 7) sequence equals: 3