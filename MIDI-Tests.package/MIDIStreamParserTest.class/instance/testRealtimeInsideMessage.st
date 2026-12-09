tests
testRealtimeInsideMessage

	self assert: (self parse: #[ 16r90 60 16rF8 100 ]) asArray equals: {
			#[ 16rF8 ].
			#[ 16r90 60 100 ] }