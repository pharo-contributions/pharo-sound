compute
refinedLagFrom: aLag
	"Refine the beat period by autocorrelating at 4, 16, 64... beats. A lag of m beats pins the period m times more finely, and each step searches only a few frames around m times the previous estimate, so the error shrinks about fourfold per step. Unlike fitting a line through the peak nearest each predicted beat, this cannot be captured by off-beat onsets: every frame of the envelope votes at every lag."

	| period multiple |
	period := aLag.
	multiple := 1.
	[ multiple * 4 * period < (frames size * 2 / 3) ] whileTrue: [
			| centre low scores best |
			multiple := multiple * 4.
			centre := (multiple * period) rounded.
			low := centre - 3.
			scores := (low to: centre + 3) collect: [ :each | self autocorrelationAt: each ].
			best := self indexOfMaximumIn: scores.
			period := low + best - 1 + (self refinementOf: scores at: best) / multiple ].
	^ period