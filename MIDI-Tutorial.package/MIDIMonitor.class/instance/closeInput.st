devices
closeInput

	input ifNil: [ ^ self ].
	input unsubscribe: inputHandler.
	input close.
	input := nil.
	inputHandler := nil