tests
testDevicesAreListed

	| devices |
	devices := MIDIDeviceInfo all.
	self assert: (devices allSatisfy: [ :each | each isInput or: [ each isOutput ] ]).
	self assert: MIDIInput devices , MIDIOutput devices equals: devices