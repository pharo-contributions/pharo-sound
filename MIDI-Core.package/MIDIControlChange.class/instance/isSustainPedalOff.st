testing
isSustainPedalOff

	^ self controller = 64 and: [ self value < 64 ]