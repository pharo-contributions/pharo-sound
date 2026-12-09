accessing
testSlowAndFastEndsOfRange
	"A click train is equally periodic at 87 and 174, and the prior centred on 120 prefers 87. As with drum and bass in rekordbox, the range decides: raised, it reads 174."

	| fast |
	self assertBpmOf: (self estimateAt: 90 seconds: 20) isNear: 90.
	fast := DJTempoEstimator new
		        minBpm: 120;
		        maxBpm: 200;
		        computeFrom: (DJOnsetEnvelope on: (DJTestSignals clickTrainAt: 174 seconds: 20 rate: 44100) rate: 44100);
		        yourself.
	self assertBpmOf: fast isNear: 174