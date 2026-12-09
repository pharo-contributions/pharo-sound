state actions
collect: aStatus

	expected := MIDIMessage dataSizeForStatus: aStatus.
	self start: aStatus.
	state := MIDIParserCollecting new.
	self emitIfComplete