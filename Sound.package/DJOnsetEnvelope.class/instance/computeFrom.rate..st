computing
computeFrom: samples rate: aSampleRate
	"samples: mono Float32Array in -1.0..1.0. Answers the receiver."

	| numHops logEnergies result |
	frameRate := aSampleRate / hopSize.
	numHops := (samples size / hopSize) ceiling.
	numHops < 2 ifTrue: [
		frames := Array new.
		^ self ].
	logEnergies := self logEnergiesOf: samples hops: numHops.
	result := Array new: numHops - 1.
	1 to: numHops - 1 do: [ :i |
		result
			at: i
			put: (((logEnergies at: i + 1) - (logEnergies at: i)) max: 0) ].
	frames := result