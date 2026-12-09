tests
testChannelMask

	input channels: #( 2 ).
	output send: (MIDINoteOn key: 60 velocity: 1 channel: 1).
	output send: (MIDINoteOn key: 61 velocity: 1 channel: 2).
	self waitFor: 2.
	self assert: (received collect: [ :each | each channel ]) asArray equals: #( 2 )