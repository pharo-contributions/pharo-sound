accessing
testLongTrackDoesNotDrift
	"Regression: beats were predicted from an integer lag, which slides
	 about 0.4 frames per beat and lost lock past roughly 30 beats. A
	 four-minute track read 1.2 BPM high."

	self assertBpmOf: (self estimateAt: 128 seconds: 240) isNear: 128