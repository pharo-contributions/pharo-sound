tests
testInputSurvivesKilledPoller
	"Regression: a terminated poll or delivery process (killed by SUnit, by hand...) used to stop input silently"

	(PortMidiPoller current instVarNamed: 'pollProcess') terminate.
	(PortMidiPoller current instVarNamed: 'deliveryProcess') terminate.
	input close.
	input := MIDIInput named: self loopbackName.
	input whenMessageDo: [ :message | received add: message ].
	output send: MIDIStop new.
	self waitFor: 1.
	self assert: received asArray equals: { MIDIStop new }