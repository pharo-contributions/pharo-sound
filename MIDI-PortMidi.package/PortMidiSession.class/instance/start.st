lifecycle
start

	self check: self library pmInitialize.
	self library timeStarted = 0 ifTrue: [ self check: self library timeStart ].
	started := true