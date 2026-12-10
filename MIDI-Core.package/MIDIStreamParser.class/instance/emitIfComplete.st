state actions
emitIfComplete

	buffer position > expected ifFalse: [ ^ self ].
	self emitMessage