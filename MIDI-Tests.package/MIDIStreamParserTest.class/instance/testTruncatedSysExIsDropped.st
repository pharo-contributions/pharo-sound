tests
testTruncatedSysExIsDropped

	self assert: (self parse: #[ 16rF0 1 2 16r90 60 100 ]) asArray equals: { #[ 16r90 60 100 ] }