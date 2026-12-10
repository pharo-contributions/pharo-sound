accessing
testShortEnvelopeHasNoResult
	"Too few frames to autocorrelate at the slowest lag."

	| estimator |
	estimator := DJTempoEstimator on:
		             (DJOnsetEnvelope on: (Float32Array new: 44100) rate: 44100).
	self deny: estimator hasResult.
	self assert: estimator bpm isNil