tests
testFailingHandlerDoesNotStopDelivery

	input whenMessageDo: [ :message | 1 / 0 ].
	output send: (MIDINoteOn key: 60 velocity: 1 channel: 1).
	output send: (MIDINoteOn key: 61 velocity: 1 channel: 1).
	self waitFor: 2.
	self assert: received size equals: 2.
	self assert: PortMidiPoller current lastFailure class equals: ZeroDivide