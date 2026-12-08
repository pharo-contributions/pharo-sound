compute
indexOfMaximumIn: aCollection

	| best index |
	best := aCollection first.
	index := 1.
	2 to: aCollection size do: [ :i |
		(aCollection at: i) > best ifTrue: [
			best := aCollection at: i.
			index := i ] ].
	^ index