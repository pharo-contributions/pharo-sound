accessing
denseTrainAt: aBpm seconds: nSeconds rate: aRate
	"Sixteenth-note hats over a quiet noise floor, with kicks on every beat after an eight-bar intro. In the intro the accent sits on the sixteenth after the beat for four bars, then on the sixteenth before it. Modelled on a real track (tagged 112.3) that defeated nearest-peak beat fitting: the strongest onset near each predicted beat jumped from one side to the other, and a line fitted through them had the wrong slope.
	The noise floor matters: the onset envelope is a log-energy difference, so over digital silence every hit gives the same spike whatever its amplitude.
	Sixteenths are placed at fractional positions, so the true tempo is exactly aBpm. Seeded, so deterministic."

	| samples total period burst after before random |
	burst := 64.
	total := aRate * nSeconds.
	period := aRate * 60 / aBpm.
	after := #( 0.08 0.25 0.12 0.2 ).
	before := #( 0.08 0.12 0.2 0.25 ).
	random := Random seed: 42.
	samples := Float32Array new: total.
	1 to: total do: [ :i | samples at: i put: random next - 0.5 * 0.02 ].
	0 to: (total - burst / (period / 4)) floor do: [ :n |
			| offset bar amplitude |
			offset := (n * period / 4) rounded.
			bar := n // 16.
			amplitude := ((bar between: 4 and: 7)
				              ifTrue: [ before ]
				              ifFalse: [ after ]) at: n \\ 4 + 1.
			(n \\ 4 = 0 and: [ bar >= 8 ]) ifTrue: [ amplitude := amplitude + 0.8 ].
			1 to: burst do: [ :k | samples at: offset + k put: (samples at: offset + k) + (amplitude * (1.0 - (k / burst))) ] ].
	^ samples