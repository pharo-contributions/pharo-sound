tests
testRunningStatus

	self assert: (self parse: #[ 16r90 60 100 62 100 64 0 ]) asArray equals: {
			#[ 16r90 60 100 ].
			#[ 16r90 62 100 ].
			#[ 16r90 64 0 ] }