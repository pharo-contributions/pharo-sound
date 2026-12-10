printing
printDescriptionOn: aStream

	aStream << 'SysEx ('.
	aStream print: bytes size.
	aStream << ' bytes)'