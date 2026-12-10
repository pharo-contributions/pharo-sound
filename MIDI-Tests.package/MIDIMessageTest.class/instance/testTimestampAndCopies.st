tests
testTimestampAndCopies

	| note moved rechanneled |
	note := MIDINoteOn key: 60 velocity: 100 channel: 1.
	moved := note withTimestamp: 42.
	rechanneled := note withChannel: 5.
	self assert: moved timestamp equals: 42.
	self assert: note timestamp equals: 0.
	self assert: moved equals: note.
	self assert: rechanneled channel equals: 5.
	self assert: note channel equals: 1