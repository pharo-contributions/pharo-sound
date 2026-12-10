running
setUp

	| device |
	super setUp.
	device := MIDIDeviceInfo inputs
		          detect: [ :each | each name = self loopbackName ]
		          ifNone: [ ^ self skip: 'no MIDI loopback port' ].
	monitor := MIDIMonitor new
		           deliversInUIProcess: false;
		           yourself.
	monitor selectInput: device.
	output := MIDIOutput named: self loopbackName