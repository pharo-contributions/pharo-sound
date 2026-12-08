running
inputPortNameThatLoopsBack
	"A port that loops MIDI back: the IAC bus on macOS (enable it in Audio MIDI Setup), loopMIDI on Windows"

	^ OSPlatform current isWindows
		  ifTrue: [ 'loopMIDI Port 1' ]
		  ifFalse: [ 'IAC Driver Bus 1' ]