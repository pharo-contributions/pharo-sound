printing
printDescriptionOn: aStream

	self printDetailOn: aStream.
	aStream << ' Channel '.
	aStream print: self channel