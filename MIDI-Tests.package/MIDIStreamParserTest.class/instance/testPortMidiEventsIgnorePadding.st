tests
testPortMidiEventsIgnorePadding

	parser parsePortMidi: (self event: #[ 16rC0 5 0 0 ]) at: 1.
	parser parsePortMidi: (self event: #[ 16rF8 0 0 0 ]) at: 2.
	self assert: (messages collect: [ :each | each bytes ]) asArray equals: {
			#[ 16rC0 5 ].
			#[ 16rF8 ] }