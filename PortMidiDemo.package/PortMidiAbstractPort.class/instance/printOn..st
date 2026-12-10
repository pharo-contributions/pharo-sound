printing
printOn: aStream

	super printOn: aStream.
	aStream << ' (' << portName asString << ')'