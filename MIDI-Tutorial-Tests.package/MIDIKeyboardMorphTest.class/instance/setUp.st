running
setUp

	super setUp.
	monitor := MIDIMonitor new
		           deliversInUIProcess: false;
		           yourself.
	morph := MIDIKeyboardMorph new
		         keyboardState: monitor keyboardState;
		         target: monitor;
		         yourself.
	morph
		position: 0 @ 0;
		extent: 22 * 24 @ 100