printing
printDetailOn: aStream

	aStream << 'Controller '.
	aStream print: self controller.
	aStream << ': '.
	aStream print: self value