parsing
parse: aCollection at: aTimestamp

	timestamp := aTimestamp.
	aCollection do: [ :byte | self nextPut: byte ]