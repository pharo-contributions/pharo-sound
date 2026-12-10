compute
autocorrelationAt: aLag
	"Divided by the number of terms, so lags are comparable to each other."

	| sum count |
	count := frames size - aLag.
	count <= 0 ifTrue: [ ^ 0 ].
	sum := 0.
	1 to: count do: [ :i |
		sum := sum + ((frames at: i) * (frames at: i + aLag)) ].
	^ sum / count