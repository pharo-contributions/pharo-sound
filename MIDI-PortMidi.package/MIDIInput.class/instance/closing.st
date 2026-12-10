hooks
closing

	PortMidiPoller current remove: self.
	buffer free.
	buffer := nil.
	parser reset