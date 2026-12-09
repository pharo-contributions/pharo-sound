tests
testSelectingTheSameInputTwiceKeepsOneSubscription

	| input |
	input := monitor input.
	monitor selectInput: input device.
	self assert: monitor input identicalTo: input.
	output send: (MIDINoteOn key: 60 velocity: 100 channel: 1).
	self waitFor: 2.
	self assert: monitor entries size equals: 1