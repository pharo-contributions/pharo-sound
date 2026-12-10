tests
testBadDeviceRaisesPortMidiError

	| error |
	error := [
		         MIDIOutput open: (MIDIDeviceInfo new
				          setId: 999
				          name: 'x'
				          interface: 'x'
				          direction: #output
				          virtual: false) ]
		         on: PortMidiError
		         do: [ :e | e ].
	self assert: error code equals: -9999.
	self assert: (error messageText includesSubstring: 'Invalid device')