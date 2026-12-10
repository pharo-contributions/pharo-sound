sending
send: aMessage at: aTimestamp
	"aTimestamp is in PortTime ms (see #now) and is honoured only when latency > 0.
	PortMidi requires non-decreasing timestamps: a message stamped earlier than one already sent goes out after it."

	aMessage writeOn: self at: aTimestamp