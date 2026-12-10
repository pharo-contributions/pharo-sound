running
tearDown

	monitor ifNotNil: [ monitor close ].
	output ifNotNil: [ output close ].
	super tearDown