initialization
initialize
"initialize the state of the receiver"
	super initialize.
""
	"SimpleMIDIPort (Squeak's MIDI support) is not part of Pharo; MIDI goes through PortMidi (MIDIScorePlayer) instead."
	Smalltalk globals at: #SimpleMIDIPort ifPresent: [ :portClass |
		portClass midiIsSupported
			ifTrue: [midiPort := portClass openDefault] ].
	channel := 1.
	velocity := 100