tests
testSelectingNoInputIsAllowed

	monitor selectInput: nil.
	self assert: monitor input isNil