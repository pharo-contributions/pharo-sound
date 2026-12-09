tests
testPortMidiSysExEvents

	#( #[ 16rF0 10 11 12 ] #[ 13 14 15 16 ] #[ 16rF8 0 0 0 ] #[ 17 16rF7 99 99 ] #[ 16rF0 1 2 3 ] #[ 16rF7 0 0 0 ] ) do: [ :each |
		parser parsePortMidi: (self event: each) at: 0 ].
	self assert: (messages collect: [ :each | each bytes ]) asArray equals: {
			#[ 16rF8 ].
			#[ 16rF0 10 11 12 13 14 15 16 17 16rF7 ].
			#[ 16rF0 1 2 3 16rF7 ] }