processing
processMessage: aMessage
	"JUCE: processNextMidiEvent()"

	^ self visit: aMessage