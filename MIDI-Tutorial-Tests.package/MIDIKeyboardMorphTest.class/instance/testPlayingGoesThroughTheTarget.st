tests
testPlayingGoesThroughTheTarget

	morph pressKey: 60.
	self assert: (monitor keyboardState isNoteOn: 60 channel: 1).
	self assert: monitor entries first source equals: 'On-Screen Keyboard'.
	morph releaseKey.
	self deny: (monitor keyboardState isNoteOnForAnyChannel: 60).
	self assert: monitor entries first message isNoteOff