accessing
assertBpmOf: anEstimator isNear: aBpm

	self assert: anEstimator hasResult.
	self assert: (anEstimator bpm - aBpm) abs < 0.1