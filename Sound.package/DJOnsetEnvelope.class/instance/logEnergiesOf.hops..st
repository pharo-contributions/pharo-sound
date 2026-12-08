computing
logEnergiesOf: samples hops: numHops
	"Log mean-square per hop. The floor keeps digital silence finite."

	| result |
	result := Array new: numHops.
	1 to: numHops do: [ :i |
		| start stop sum |
		start := i - 1 * hopSize + 1.
		stop := start + hopSize - 1 min: samples size.
		sum := 0.
		start to: stop do: [ :j | sum := sum + (samples at: j) squared ].
		result at: i put: (sum / (stop - start + 1) + 1e-10) ln ].
	^ result