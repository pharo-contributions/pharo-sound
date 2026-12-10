tests
testDeselectingStopsListening

	monitor selectInput: nil.
	output send: (MIDINoteOn key: 60 velocity: 100 channel: 1).
	200 milliSeconds wait.
	self assert: monitor entries isEmpty