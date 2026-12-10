instance creation
default

	| session |
	session := PortMidiSession current.
	^ self open: (session deviceAt: (session check: self defaultDeviceId))