initialization
initialize

	super initialize.
	buffer := WriteStream on: (ByteArray new: 64).
	timestamp := 0.
	action := [ :message |  ].
	self beIdle