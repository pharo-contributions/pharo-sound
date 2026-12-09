accessing
testEnvelopeIsNonNegative

	| env |
	env := DJOnsetEnvelope
		       on: (self clickTrainAt: 120 seconds: 6 rate: 44100)
		       rate: 44100.
	self deny: (env frames anySatisfy: [ :each | each < 0 ])