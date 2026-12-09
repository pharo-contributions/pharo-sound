accessing
testSizeIsHopsMinusOne

	| env |
	env := DJOnsetEnvelope on: (Float32Array new: 5120) rate: 44100.
	self assert: env size equals: 9