tests
testInputSurvivesSessionRestart
	"Regression: stopping the poller used to leave its queue locked"

	PortMidiSession current stop.
	input := MIDIInput named: self loopbackName.
	input whenMessageDo: [ :message | received add: message ].
	output := MIDIOutput named: self loopbackName.
	output send: MIDIStart new.
	self waitFor: 1.
	self assert: received asArray equals: { MIDIStart new }