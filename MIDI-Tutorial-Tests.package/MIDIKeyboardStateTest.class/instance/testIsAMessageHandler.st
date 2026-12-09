tests
testIsAMessageHandler
	"A visitor understands #value:, so it can be passed to MIDIInput>>whenMessageDo:"

	state value: (MIDINoteOn key: 61 velocity: 1 channel: 16).
	self assert: (state isNoteOn: 61 channel: 16)