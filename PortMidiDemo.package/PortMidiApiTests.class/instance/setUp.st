running
setUp

	super setUp.
	api := PortMidiApi.
	(api inputPortNames includes: self inputPortNameThatLoopsBack) ifFalse: [ self skip: 'no MIDI loopback port' ]