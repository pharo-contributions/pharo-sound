accessing
testPeaksAlignWithClicks
	"120 BPM at 44100 with hop 512 is 22050 / 512 = 43.07 frames per beat,
	 so consecutive peaks sit 43 or 44 frames apart."

	| env peaks gaps |
	env := DJOnsetEnvelope
		       on: (self clickTrainAt: 120 seconds: 6 rate: 44100)
		       rate: 44100.
	peaks := self peakIndicesOf: env.
	gaps := (2 to: peaks size) collect: [ :i |
		        (peaks at: i) - (peaks at: i - 1) ].
	self assert: gaps notEmpty.
	self assert: (gaps allSatisfy: [ :each | each between: 42 and: 45 ])