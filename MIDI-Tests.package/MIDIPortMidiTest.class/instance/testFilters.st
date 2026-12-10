tests
testFilters

	self assert: (MIDIFilter clock , MIDIFilter activeSensing) mask equals: (1 bitShift: 8) + (1 bitShift: 14).
	self assert: (MIDIFilter realtime mask bitAnd: MIDIFilter clock mask) equals: MIDIFilter clock mask.
	self assert: MIDIFilter none mask equals: 0