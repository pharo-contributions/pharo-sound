running
tearDown

	input ifNotNil: [ input close ].
	output ifNotNil: [ output close ].
	super tearDown