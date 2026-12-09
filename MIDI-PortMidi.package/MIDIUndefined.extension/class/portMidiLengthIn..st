*MIDI-PortMidi
portMidiLengthIn: aPackedEvent
	"A data byte first means a sysex continuation event"

	^ MIDISysEx portMidiLengthIn: aPackedEvent