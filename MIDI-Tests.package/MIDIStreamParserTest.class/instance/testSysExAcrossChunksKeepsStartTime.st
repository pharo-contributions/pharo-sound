tests
testSysExAcrossChunksKeepsStartTime

	parser parse: #[ 16rF0 1 2 ] at: 10.
	parser parse: #[ 16rF8 3 16rF7 ] at: 20.
	self assert: (messages collect: [ :each | each bytes ]) asArray equals: {
			#[ 16rF8 ].
			#[ 16rF0 1 2 3 16rF7 ] }.
	self assert: messages first timestamp equals: 20.
	self assert: messages last timestamp equals: 10