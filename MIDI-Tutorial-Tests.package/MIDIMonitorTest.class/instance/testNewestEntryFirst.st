tests
testNewestEntryFirst

	monitor receive: (MIDINoteOn key: 60 velocity: 100 channel: 1) from: 'a'.
	monitor receive: (MIDINoteOff key: 60 channel: 1) from: 'b'.
	self assert: (monitor entries collect: [ :each | each source ]) asArray equals: #( 'b' 'a' )