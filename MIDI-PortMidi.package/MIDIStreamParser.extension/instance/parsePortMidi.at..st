*MIDI-PortMidi
parsePortMidi: aPackedMessage at: aTimestamp
	"Feed one PmEvent: only its meaningful bytes, since short events are zero padded"

	| bytes |
	bytes := (1 to: 4) collect: [ :index | aPackedMessage byteAt: index ].
	self parse: (bytes first: ((MIDIMessage classForStatus: bytes first) portMidiLengthIn: bytes)) at: aTimestamp