initialization
openMIDIPort

	| portClass portNum |
	portClass := Smalltalk globals at: #SimpleMIDIPort ifAbsent: [
		^ self inform: 'SimpleMIDIPort is not available in this image' translated ].
	portNum := portClass outputPortNumFromUser.
	portNum ifNil: [^ self].
	midiPort := portClass openOnPortNumber: portNum.
