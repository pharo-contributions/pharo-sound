compute
phaseForPeriod: aPeriod
	"The first beat, zero-based in frames, 0 <= phase < aPeriod. Fold the whole envelope at aPeriod; at the right period the beats pile up in one bin. Bins are smoothed with their neighbours, since onsets jitter by a frame, and the peak is refined parabolically."

	| sums smoothed best |
	sums := Array new: aPeriod ceiling withAll: 0.
	1 to: frames size do: [ :i |
			| bin |
			bin := (i - 1 \\ aPeriod) floor + 1.
			sums at: bin put: (sums at: bin) + (frames at: i) ].
	smoothed := (1 to: sums size) collect: [ :bin | (sums atWrap: bin - 1) + (sums at: bin) + (sums atWrap: bin + 1) ].
	best := self indexOfMaximumIn: smoothed.
	^ best - 1 + (self refinementOf: smoothed at: best) \\ aPeriod