class initialization
playMidiFile: fullName
	"Play a MIDI file."
 
	Smalltalk at: #MIDIFileReader ifPresent: [:midiReader |
			| f score |
			f := ReadStream on: fullName asFileReference binaryReadStream upToEnd.
			score := (midiReader new readMIDIFrom: f) asScore.
			self openOn: score title: (fullName asFileReference baseName)]
