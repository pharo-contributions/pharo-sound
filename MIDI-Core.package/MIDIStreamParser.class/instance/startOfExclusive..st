byte actions
startOfExclusive: aByte

	runningStatus := nil.
	self start: aByte.
	state := MIDIParserInSysEx new