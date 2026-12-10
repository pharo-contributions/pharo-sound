accessing
clickTrainAt: aBpm seconds: nSeconds rate: aRate
	"Decaying 64-sample bursts at aBpm, silence between. Short enough that
	 a burst sits inside one hop, so each click yields one envelope peak."

	| samples total period burst |
	burst := 64.
	total := aRate * nSeconds.
	period := (aRate * 60 / aBpm) rounded.
	samples := Float32Array new: total.
	0 to: total - burst by: period do: [ :offset |
		1 to: burst do: [ :k |
			samples at: offset + k put: 1.0 - (k / burst) ] ].
	^ samples