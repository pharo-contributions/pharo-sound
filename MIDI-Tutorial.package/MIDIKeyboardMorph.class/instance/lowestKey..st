accessing
lowestKey: aKey
	"Must be a C, for example 36, 48 or 60"

	self assert: aKey \\ 12 = 0 description: 'the lowest key must be a C'.
	lowestKey := aKey.
	self changed