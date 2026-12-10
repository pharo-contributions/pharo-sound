accessing
testFastTempoIsNotHalved
	"Regression: with octaveSigma at 0.9 this answered 75."

	self assertBpmOf: (self estimateAt: 150 seconds: 20) isNear: 150