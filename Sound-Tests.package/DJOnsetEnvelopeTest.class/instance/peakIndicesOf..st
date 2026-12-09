accessing
peakIndicesOf: anEnvelope
	"Frames above half the maximum. One per click, given the generator above."

	| frames threshold |
	frames := anEnvelope frames.
	threshold := (frames inject: 0 into: [ :a :b | a max: b ]) / 2.
	^ (1 to: frames size) select: [ :i | (frames at: i) > threshold ]