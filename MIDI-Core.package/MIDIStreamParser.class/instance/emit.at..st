private
emit: aByteArray at: aTimestamp

	action value: (MIDIMessage fromBytes: aByteArray timestamp: aTimestamp)