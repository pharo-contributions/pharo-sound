tests
testLogIsBounded

	monitor maxEntries + 10 timesRepeat: [ monitor receive: MIDIClock new from: 'clock' ].
	self assert: monitor entries size equals: monitor maxEntries