accessing
scaledValue
	"Answer my value mapped from 0..1 onto minVal..maxVal. Integer bounds give integer values."

	| scaled |
	scaled := minVal + (value * (maxVal - minVal)).
	^ (minVal isInteger and: [ maxVal isInteger ])
		ifTrue: [ scaled rounded ]
		ifFalse: [ scaled ]