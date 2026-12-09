tests
testDescription

	| entry |
	entry := MIDIMonitorEntry message: ((MIDINoteOn key: 60 velocity: 100 channel: 1) withTimestamp: 1500) source: 'IAC'.
	self assert: (entry descriptionSince: 500) equals: '00:00:01.000 - Note on C3 Velocity 100 Channel 1 (IAC)'