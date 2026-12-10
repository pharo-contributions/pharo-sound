compute
refinementOf: scores at: anIndex
	"Parabolic interpolation through three points. Answers a fractional
	 lag offset between -0.5 and 0.5. Zero at either edge of the range."

	| left centre right denominator |
	(anIndex = 1 or: [ anIndex = scores size ]) ifTrue: [ ^ 0 ].
	left := scores at: anIndex - 1.
	centre := scores at: anIndex.
	right := scores at: anIndex + 1.
	denominator := left - (2 * centre) + right.
	denominator = 0 ifTrue: [ ^ 0 ].
	^ (left - right) / (2 * denominator)