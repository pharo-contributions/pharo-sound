initialization
initialize

	super initialize.
	session := PortMidiSession current.
	ownsDevice := false