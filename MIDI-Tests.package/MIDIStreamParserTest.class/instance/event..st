helpers
event: aByteArray
	"A PmEvent message word, as PortMidi packs it"

	^ aByteArray unsignedLongAt: 1 bigEndian: false