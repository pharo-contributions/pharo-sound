writing
writeShort: aPackedMessage at: aTimestamp

	session check: (self library writeShort: stream at: aTimestamp message: aPackedMessage)