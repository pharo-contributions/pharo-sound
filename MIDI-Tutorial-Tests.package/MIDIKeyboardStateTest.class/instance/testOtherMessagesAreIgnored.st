tests
testOtherMessagesAreIgnored

	state processMessage: (MIDIPitchBend value: 9000 channel: 1).
	state processMessage: MIDIClock new.
	self assert: changes isEmpty