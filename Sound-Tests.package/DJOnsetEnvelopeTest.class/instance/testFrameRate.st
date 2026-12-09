accessing
testFrameRate

	| env |
	env := DJOnsetEnvelope on: (Float32Array new: 44100) rate: 44100.
	self assert: env frameRate equals: 44100 / 512