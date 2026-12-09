hooks
opened

	buffer := ExternalAddress allocate: self class eventsPerRead * 8.
	self applyFilter.
	PortMidiPoller current add: self