signalling
check: aResult
	"Answer aResult, or signal the PmError it encodes"

	aResult < 0 ifTrue: [ ^ self new signalCode: aResult ].
	^ aResult