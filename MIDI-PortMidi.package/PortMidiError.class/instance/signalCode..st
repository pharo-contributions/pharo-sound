signalling
signalCode: aNumber

	code := aNumber.
	hostText := aNumber = self class hostErrorCode
		            ifTrue: [ PortMidiFFI uniqueInstance hostErrorText ]
		            ifFalse: [ '' ].
	^ self signal