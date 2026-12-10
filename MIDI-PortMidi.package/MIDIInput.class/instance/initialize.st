initialization
initialize

	super initialize.
	announcer := Announcer new.
	filter := MIDIFilter activeSensing.
	channelMask := 16rFFFF.
	parser := MIDIStreamParser onMessage: [ :message |
		          PortMidiPoller current enqueue: (MIDIMessageReceived input: self message: message) ]