instance creation
value: aValue channel: aChannel
	"aValue is 0..16383, 8192 being the centre"

	^ self channel: aChannel data: aValue data: (aValue bitShift: -7)