compute
computeFrom: aDJOnsetEnvelope
	"Answers the receiver. bpm stays nil if the envelope is too short."

	| minLag maxLag scores best lag |
	frames := self smoothed: aDJOnsetEnvelope frames.
	frameRate := aDJOnsetEnvelope frameRate.
	bpm := nil.
	phase := nil.
	minLag := (self lagForBpm: maxBpm) floor max: 1.
	maxLag := (self lagForBpm: minBpm) ceiling.
	frames size < (maxLag * 2) ifTrue: [ ^ self ].
	scores := self scoresFrom: minLag to: maxLag.
	best := self indexOfMaximumIn: scores.
	lag := minLag + best - 1 + (self refinementOf: scores at: best).
	lag := self refinedLagFrom: lag.
	phase := self phaseForPeriod: lag.
	bpm := (self bpmForLag: lag) asFloat