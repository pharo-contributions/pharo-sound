tests
testReceiveUpdatesKeyboardLogAndViews

	monitor receive: (MIDINoteOn key: 60 velocity: 100 channel: 1) from: 'test'.
	self assert: (monitor keyboardState isNoteOn: 60 channel: 1).
	self assert: monitor entries size equals: 1.
	self assert: monitor entries first source equals: 'test'.
	self assert: added asArray equals: monitor entries asArray