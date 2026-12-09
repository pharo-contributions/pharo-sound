accessing
testSilenceGivesZeroEnvelope

	| env |
	env := DJOnsetEnvelope on: (Float32Array new: 44100) rate: 44100.
	self assert: (env frames allSatisfy: [ :each | each = 0 ])