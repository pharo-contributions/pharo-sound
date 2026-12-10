class initialization
initialize

	MIDIMessage buildStatusTable.
	Actions := (0 to: 255) collect: [ :byte | (MIDIMessage classForStatus: byte) parserAction ].
	1 to: 128 do: [ :index | Actions at: index put: #dataByte: ].
	Actions at: 16rF7 + 1 put: #endOfExclusive: