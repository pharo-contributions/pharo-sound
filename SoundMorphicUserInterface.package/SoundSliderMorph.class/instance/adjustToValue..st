accessing
adjustToValue: aNumber
	"Move the slider to show aNumber, given in the minVal..maxVal range, without notifying the target."

	maxVal = minVal ifTrue: [ ^ self value: 0.0 ].
	self value: ((aNumber - minVal) / (maxVal - minVal)) asFloat