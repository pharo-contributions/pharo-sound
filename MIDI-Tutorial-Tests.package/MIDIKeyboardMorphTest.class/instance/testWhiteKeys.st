tests
testWhiteKeys

	self assert: (morph keyAt: 5 @ 90) equals: 48.
	self assert: (morph keyAt: 24 + 5 @ 90) equals: 50.
	self assert: (morph keyAt: 7 * 24 + 5 @ 90) equals: 60