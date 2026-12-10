tests
testPackedForPortMidi

	self assert: (MIDINoteOn key: 60 velocity: 100 channel: 1) packed equals: 16r643C90.
	self assert: MIDIClock new packed equals: 16rF8