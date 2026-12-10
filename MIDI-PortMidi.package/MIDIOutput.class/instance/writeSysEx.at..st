writing
writeSysEx: aByteArray at: aTimestamp

	session check: (self library writeSysEx: stream at: aTimestamp bytes: aByteArray)