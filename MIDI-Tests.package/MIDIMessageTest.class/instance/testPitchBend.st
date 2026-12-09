tests
testPitchBend

	self assert: (MIDIPitchBend semitones: 0 range: 2 channel: 1) value equals: 8192.
	self assert: (MIDIPitchBend semitones: 2 range: 2 channel: 1) value equals: 16383.
	self assert: (MIDIPitchBend semitones: -2 range: 2 channel: 1) value equals: 0.
	self assert: (MIDIPitchBend value: 9000 channel: 1) bend equals: 808