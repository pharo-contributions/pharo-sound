tests
testTimecode

	self assert: (MIDIMonitorEntry timecode: 0) equals: '00:00:00.000'.
	self assert: (MIDIMonitorEntry timecode: 3723004) equals: '01:02:03.004'.
	self assert: (MIDIMonitorEntry timecode: -5) equals: '00:00:00.000'