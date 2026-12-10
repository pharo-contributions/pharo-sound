accessing
testShortInputIsEmpty
	"Fewer than two hops: a difference needs two."

	| env |
	env := DJOnsetEnvelope on: (Float32Array new: 100) rate: 44100.
	self assert: env frames isEmpty