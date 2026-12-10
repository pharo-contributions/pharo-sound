tests
testHardwareMessagesReachKeyboardAndLog

	| sent |
	sent := MIDINoteOn key: 60 velocity: 100 channel: 1.
	output send: sent.
	self waitFor: 1.
	self assert: monitor entries first message equals: sent.
	self assert: monitor entries first source equals: self loopbackName.
	self assert: monitor entries first timestamp > 0.
	self assert: (monitor keyboardState isNoteOn: 60 channel: 1)