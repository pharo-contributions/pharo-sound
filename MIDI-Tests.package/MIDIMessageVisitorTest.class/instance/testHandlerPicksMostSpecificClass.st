tests
testHandlerPicksMostSpecificClass

	| handler |
	handler := MIDIMessageHandler new
		           on: MIDIChannelMessage
		           do: [ :message | #channel ];
		           on: MIDINoteOn
		           do: [ :message | message key ];
		           yourself.
	self assert: (handler value: (MIDINoteOn key: 61 velocity: 1 channel: 1)) equals: 61.
	self assert: (handler value: (MIDIControlChange allNotesOff: 1)) equals: #channel.
	self assert: (handler value: MIDIClock new) isNil