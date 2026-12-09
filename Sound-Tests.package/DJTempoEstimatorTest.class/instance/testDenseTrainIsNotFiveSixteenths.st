accessing
testDenseTrainIsNotFiveSixteenths
	"Regression: onsets are one-frame spikes, so at 124 BPM the beat period of 41.7 frames split its autocorrelation between lags 41 and 42, while five sixteenths (52.1 frames) landed on lag 52 and won: this read 98.9."

	| estimator |
	estimator := DJTempoEstimator on: (DJOnsetEnvelope on: (DJTestSignals denseTrainAt: 124 seconds: 60 rate: 44100) rate: 44100).
	self assertBpmOf: estimator isNear: 124