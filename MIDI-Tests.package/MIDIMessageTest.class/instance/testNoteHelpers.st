tests
testNoteHelpers

	self assert: (MIDIMessage noteName: 60) equals: 'C3'.
	self assert: (MIDIMessage noteName: 61) equals: 'C#3'.
	self assert: (MIDIMessage noteName: 60 octaveForMiddleC: 4) equals: 'C4'.
	self assert: (MIDIMessage frequencyOf: 69) equals: 440.0.
	self assert: ((MIDIMessage frequencyOf: 81) closeTo: 880.0)