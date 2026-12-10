converting
packed
	"PortMidi short-message layout: status in the low byte"

	^ bytes reversed inject: 0 into: [ :packed :byte | (packed bitShift: 8) + byte ]