accessing
testPhaseFallsWithinFirstBeat

	| estimator lag |
	estimator := self estimateAt: 128 seconds: 20.
	lag := estimator frameRate * 60 / estimator bpm.
	self assert: estimator phase >= 0.
	self assert: estimator phase < lag