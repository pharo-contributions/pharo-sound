tests
testSystemMessagesClearRunningStatus

	self assert: (self parse: #[ 16r90 60 100 16rF7 61 62 ]) size equals: 1.
	messages removeAll.
	self assert: (self parse: #[ 16rC0 5 16rF3 1 6 ]) asArray equals: {
			#[ 16rC0 5 ].
			#[ 16rF3 1 ] }.
	messages removeAll.
	self assert: (self parse: #[ 16rC0 5 16rF4 6 ]) asArray equals: { #[ 16rC0 5 ] }