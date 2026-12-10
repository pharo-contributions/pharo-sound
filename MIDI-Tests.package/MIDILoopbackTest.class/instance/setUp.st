running
setUp

	super setUp.
	(MIDIInput devices anySatisfy: [ :each | each name = self loopbackName ]) ifFalse: [ ^ self skip: 'no MIDI loopback port' ].
	received := OrderedCollection new.
	input := MIDIInput named: self loopbackName.
	input whenMessageDo: [ :message | received add: message ].
	output := MIDIOutput named: self loopbackName