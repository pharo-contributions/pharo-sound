*MIDI-PortMidi
portMidiLengthIn: aPackedEvent
	"Sysex events carry 4 bytes, up to and including EOX"

	^ aPackedEvent indexOf: 16rF7 ifAbsent: [ aPackedEvent size ]