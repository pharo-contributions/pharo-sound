tests
testStrayDataIsIgnored

	self assert: (self parse: #[ 1 2 3 16rC0 5 ]) asArray equals: { #[ 16rC0 5 ] }