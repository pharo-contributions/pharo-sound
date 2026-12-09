instance creation
beat: aNumber

	^ self data: {
			  (aNumber bitAnd: 127).
			  ((aNumber bitShift: -7) bitAnd: 127) }