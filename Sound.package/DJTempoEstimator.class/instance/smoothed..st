compute
smoothed: anArray
	"Binomial 1-4-6-4-1 smoothing. Onsets are one-frame spikes, so a beat period that falls between two integer lags splits its autocorrelation across both, and a rival period landing on one integer lag (five sixteenths instead of four) can outscore it. Spreading each spike over a few frames makes autocorrelation vary smoothly with lag, which also makes parabolic interpolation accurate. Symmetric, so beats do not move."

	| weights result |
	weights := #( 1 4 6 4 1 ).
	result := Array new: anArray size.
	1 to: anArray size do: [ :i |
			| sum |
			sum := 0.
			-2 to: 2 do: [ :d |
					| j |
					j := i + d.
					(j between: 1 and: anArray size) ifTrue: [ sum := sum + ((weights at: d + 3) * (anArray at: j)) ] ].
			result at: i put: sum / 16 ].
	^ result