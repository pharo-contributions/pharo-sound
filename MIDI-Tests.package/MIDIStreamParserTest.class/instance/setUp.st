running
setUp

	super setUp.
	messages := OrderedCollection new.
	parser := MIDIStreamParser onMessage: [ :message | messages add: message ]