initialization
initialize

	super initialize.
	keyboardState := MIDIKeyboardState new.
	entries := OrderedCollection new.
	announcer := Announcer new.
	deliversInUIProcess := true.
	startTime := self now