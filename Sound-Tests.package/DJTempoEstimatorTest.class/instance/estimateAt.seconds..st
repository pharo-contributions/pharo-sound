accessing
estimateAt: aBpm seconds: nSeconds

	^ DJTempoEstimator on: (DJOnsetEnvelope
			   on: (DJTestSignals clickTrainAt: aBpm seconds: nSeconds rate: 44100)
			   rate: 44100)