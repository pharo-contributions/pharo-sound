tests
testZeroDataSystemCommon

	self assert: (self parse: #[ 16rF6 ]) asArray equals: { #[ 16rF6 ] }