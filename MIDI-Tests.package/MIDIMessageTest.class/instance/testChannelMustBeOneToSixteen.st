tests
testChannelMustBeOneToSixteen

	self should: [ MIDINoteOn key: 60 velocity: 1 channel: 17 ] raise: AssertionFailure.
	self should: [ MIDINoteOn key: 60 velocity: 1 channel: 0 ] raise: AssertionFailure