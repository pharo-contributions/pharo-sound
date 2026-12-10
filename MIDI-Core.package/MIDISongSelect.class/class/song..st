instance creation
song: aNumber

	^ self data: { (aNumber bitAnd: 127) }