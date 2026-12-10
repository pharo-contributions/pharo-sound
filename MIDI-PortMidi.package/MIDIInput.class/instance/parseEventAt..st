polling
parseEventAt: anOffset
	"A PmEvent is a 32-bit packed message followed by a 32-bit timestamp"

	parser parsePortMidi: (buffer unsignedLongAt: anOffset + 1) at: (buffer signedLongAt: anOffset + 5)