instance creation
semitones: aBend range: aRange channel: aChannel
	"Bend by aBend semitones, the wheel covering +/- aRange semitones"

	^ self value: ((aBend / aRange * 8192) rounded + 8192 min: 16383 max: 0) channel: aChannel