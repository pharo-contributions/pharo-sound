tests
testUnscheduledMessagesAreStamped

	| before |
	before := monitor now.
	monitor receive: (MIDINoteOn key: 60 velocity: 100 channel: 1) from: 'test'.
	self assert: monitor entries first timestamp >= before