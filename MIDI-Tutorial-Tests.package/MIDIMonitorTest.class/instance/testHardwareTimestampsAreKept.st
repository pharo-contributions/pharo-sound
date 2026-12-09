tests
testHardwareTimestampsAreKept

	monitor receive: ((MIDINoteOn key: 60 velocity: 100 channel: 1) withTimestamp: 1234) from: 'test'.
	self assert: monitor entries first timestamp equals: 1234