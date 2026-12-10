tests
testBlackKeysLieOnTop

	self assert: (morph keyAt: 24 @ 10) equals: 49. "C# in the upper part..."
	self assert: (morph keyAt: 20 @ 90) equals: 48. "...C below it"
	self assert: (morph keyAt: 2 * 24 @ 10) equals: 51.
	self assert: (morph keyAt: 3 * 24 - 2 @ 10) equals: 52 "no black key between E and F"