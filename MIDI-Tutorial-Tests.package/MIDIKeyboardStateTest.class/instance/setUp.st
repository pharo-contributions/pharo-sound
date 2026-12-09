running
setUp

	super setUp.
	state := MIDIKeyboardState new.
	changes := OrderedCollection new.
	state whenChangedDo: [ :change | changes add: change ] for: self