instance creation
sequence: aNumber value: aNibble

	^ self data: { ((aNumber bitShift: 4) + aNibble) }