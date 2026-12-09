printing
printDetailOn: aStream

	aStream << 'Aftertouch ' << (MIDIMessage noteName: self key) << ': '.
	aStream print: self pressure