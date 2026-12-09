tests
testDescriptions

	self assert: (MIDINoteOn key: 60 velocity: 100 channel: 1) printString equals: 'Note on C3 Velocity 100 Channel 1'.
	self assert: (MIDIControlChange controller: 7 value: 100 channel: 2) printString equals: 'Controller 7: 100 Channel 2'.
	self assert: (MIDIPitchBend value: 8192 channel: 1) printString equals: 'Pitch wheel 8192 Channel 1'.
	self assert: MIDIClock new printString equals: 'Clock'.
	self assert: (MIDISysEx data: #[ 1 2 3 ]) printString equals: 'SysEx (5 bytes)'.
	self assert: (MIDIMessage fromBytes: #[ 16rF2 1 2 ]) printString equals: 'SongPosition F2 01 02'